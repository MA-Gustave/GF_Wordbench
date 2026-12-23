# GF_Wordbench — intégration du système linguistique kOA

**Statut : orientation candidate de reprise, 21 décembre 2026.** Cette page complète les documents existants; elle ne remplace ni les contrats propriétaires, ni les pins, ni les preuves et états historiques. Aucun nouveau runtime, contrat wire ou admission livré ici.

## Responsabilité

Atelier propriétaire de qualification des grammaires, fonctions, paradigmes et preuves GF par langue.

## État documenté

1.4.0; inspection de handoff SemantiK candidat, compilation/scénarios/revue séparés. Aucune qualification SenTient inverse attestée.

## Travaux et frontière de consommation

Réutiliser `docs/integration/DIK_SA_LEXICAL_CANDIDATES_v09.md`, `tools/build_dik_semantik_lexicon.py` et les artefacts de mapping revus. Une référence GF peut être candidate sans fonction compilée (`gf_verified=false`). Proposer, après U2b, un profil de qualification SenTient distinct : parse réel, ensemble des AST, morphologie, non-couverture, ambiguïté, stabilité, version GF/RGL/WordNet/PGF et empreintes; tests fr/en d'abord; parité de sens avec le profil SemantiK. Les diagnostics déterministes et les goldens de revue restent différents. Ne pas substituer UDPipe/embeddings à l'analyse stricte, ni transformer une campagne candidate en release. Le handoff existant `semantik-wordbench-handoff-v1` demeure spécifique à son contrat, pas une admission universelle.

## Invariants de reprise

- **Cap :** texte → interprétation sémantique candidate (SenTient) → validation par les propriétaires → Kristal → plan et réalisation (SemantiK Architect / GF). Le parcours direct Skope/Kristalizer et les voies EncyK assistées par IA restent distincts et valables. SenTient est facultatif pour une source déjà structurée.
- **Profil strict candidat :** aucune inférence par modèle entraîné à l'exécution (pas de LLM, embeddings, classifieur neuronal, classement appris). Ressources externes produites par des méthodes statistiques : observations avec provenance et politique explicite, jamais vérité ni sélection implicite; leur admission reste à décider. IA de développement et moteur d'exécution sont distincts.
- Une forme, un lexème, un sens, une fonction GF, un synset/ILI et un Q/P sont des identités distinctes. KQ/KP exige son namespace et le contrat autorisé; l'espace projeté `wikidata` ne crée aucune équivalence dans un autre namespace. KA/KS et valeurs demeurent sous autorité Framework/producteur. Aucun rapprochement par chiffres, similarité, score ou traduction seul.
- Ne pas masquer ambiguïtés, absence, recherche tronquée, déclarations non vérifiées, fallback affichage, modalité, négation, temporalité ou provenance. Un repli anglais de diK n'est pas une traduction grammaticale de la langue demandée.
- Réutiliser ressources et reçus existants. Ni appel réseau implicite, ni recompilation globale de diK, ni nouveau dump, ni activation RuntimeSet, ni écriture canonique, ni publication/push. Une action autorisée suit les contrats et tests du propriétaire.
- Ne jamais annoncer une capacité opérationnelle ou une certification depuis un plan, une fixture ou une sélection de langues. Conserver les anciens contrats, preuves, historiques et versions dans leur périmètre; toute évolution incompatible nécessite une décision du propriétaire.

## Consulter les autorités

- Vue d'ensemble : `kOA-Digital-Ecosystem : docs/2-Technical-Reference/40-integration/multilingual/SENTIENT_LINGUISTIC_ARCHITECTURE.md` (résoudre le dépôt via C0; ne pas supposer un chemin Git/branche).
- Navigation IA locale : [guide de reprise IA](ai/SENTIENT_LINGUISTIC_NAVIGATION.md).
- Dépôts partenaires : diK, SenTient, SemantiK-Architect, GF_Observatory, GF_RGL_AI_Compendium. Leurs guides `docs/SENTIENT_LINGUISTIC_INTEGRATION.md` (`Docs/` pour SenTient) décrivent leur propre frontière.

### Sources locales (documents existants, contrats propriétaires conservés)

- [docs/integration/DIK_SA_LEXICAL_CANDIDATES_v09.md](integration/DIK_SA_LEXICAL_CANDIDATES_v09.md)
- [docs/integration/SEMANTIK_HANDOFF.md](integration/SEMANTIK_HANDOFF.md)
- [docs/architecture/PRODUCT_BOUNDARIES.md](architecture/PRODUCT_BOUNDARIES.md)
- [docs/architecture/COMPONENT_MAP.md](architecture/COMPONENT_MAP.md)
- [docs/MULTILINGUE_ARCHITECTURE.md](MULTILINGUE_ARCHITECTURE.md)
