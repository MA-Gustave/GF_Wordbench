"""A GF probe campaign cannot bypass SemantiK Architect release conformance."""
from __future__ import annotations
from pathlib import Path
import json
import zipfile
import pytest
from gf_wordbench.practical.semantik_handoff import build_handoff, CROSSWALK, LANGUAGES


def fixture(
    tmp_path: Path,
    *,
    languages: tuple[str, ...] = ('Eng',),
    declared_languages: tuple[str, ...] | None = None,
    changed_scenario: tuple[str, dict[str, str]] | None = None,
) -> Path:
    zpath = tmp_path / 'defluens-batch-full-fixture.zip'
    entry_languages = languages if declared_languages is None else declared_languages
    summary = {
        'schema_id': 'defluens.pilot-batch', 'mode': 'full', 'batch_id': 'fixture',
        'entries': [{'language': lang} for lang in entry_languages],
    }
    with zipfile.ZipFile(zpath, 'w') as z:
        z.writestr('defluens-batch-fixture/batch_summary.json', json.dumps(summary))
        for index, lang in enumerate(languages):
            scenarios = [
                {'id': sid, 'status': 'candidate_for_review', 'candidate': 'Mira arrived',
                 'source_sha256': 'a' * 64, 'script_sha256': 'b' * 64}
                for sid in CROSSWALK
            ]
            if changed_scenario and lang == changed_scenario[0]:
                scenarios[0].update(changed_scenario[1])
            pilot = {'language': lang, 'scenarios': scenarios}
            z.writestr(
                f'defluens-batch-fixture/languages/defluens-pilot-{lang}-{index}/pilot_run.json',
                json.dumps(pilot),
            )
    return zpath


def test_reports_all_semantic_gaps_without_faking_release(tmp_path):
    report=build_handoff(fixture(tmp_path))
    assert report['scenario_count']==15
    assert report['gf_candidates']==15
    assert report['release_ready'] is False
    assert report['sa_conformance_passed'] is False
    assert report['complete_14_language_workload'] is False
    assert report['source_hashes_reverified'] is False
    assert len([r for r in report['rows'] if r['sa_operation_candidate'] is None])==3


@pytest.mark.parametrize('language', ['Eng', 'Rus'])
def test_rejects_tampered_source_reference(tmp_path, language):
    with pytest.raises(ValueError,match='identity'):
        build_handoff(fixture(tmp_path, languages=('Eng', 'Rus'),
                              changed_scenario=(language, {'source_sha256': 'not a hash'})))


def test_extended_campaign_projects_only_historical_semantik_workload(tmp_path):
    archive = fixture(tmp_path, languages=(*LANGUAGES, 'Hrv', 'Rus', 'Gre'))
    report = build_handoff(archive)
    assert report['language_count'] == 14
    assert report['scenario_count'] == report['gf_candidates'] == 210
    assert report['complete_14_language_workload'] is True
    assert report['release_ready'] is False
    assert {row['language'] for row in report['rows']} == set(LANGUAGES)


def test_rejects_campaign_without_any_language_in_handoff_scope(tmp_path):
    with pytest.raises(ValueError, match='handoff scope'):
        build_handoff(fixture(tmp_path, languages=('Hrv', 'Rus', 'Gre')))


def test_rejects_unknown_scenario_in_unprojected_language(tmp_path):
    with pytest.raises(ValueError, match='unknown/duplicate scenario'):
        build_handoff(fixture(tmp_path, languages=('Eng', 'Rus'),
                              changed_scenario=('Rus', {'id': 'unknown'})))


@pytest.mark.parametrize(('languages', 'declared_languages', 'error'), [
    (('Eng', 'Unknown'), ('Eng',), 'language report'),
    (('Eng', 'Rus', 'Rus'), ('Eng', 'Rus'), 'language report'),
    (('Eng', 'Rus'), ('Eng', 'Rus', 'Rus'), 'batch language identity'),
    (('Eng', 'Rus'), ('Eng', 'Hrv'), 'language inventory differs'),
])
def test_rejects_invalid_archive_language_inventory(tmp_path, languages, declared_languages, error):
    with pytest.raises(ValueError, match=error):
        build_handoff(fixture(tmp_path, languages=languages, declared_languages=declared_languages))
