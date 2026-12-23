<!-- kOA-dik-v6-cible-20261128:begin -->
> **Architecture cible kOA / diK V6 — 28 novembre 2026.** Lire [la cible de ce dépôt](ARCHITECTURE_CIBLE_DIK_V6.md). Le périmètre 13 langues de cette note est historique ; la cible comporte 14 codes de demande. Les états de version et contrats ci-dessous restent applicables à l’exécution jusqu’à leur révision explicite.
<!-- kOA-dik-v6-cible-20261128:end -->

# GF_Wordbench / diK — lexical evidence is not a GF release

**Coordination-only, 24 November 2026.** The Windows checkout root is
`C:\mycode\Grammatical-Framework\GF_Wordbench` (the `.git` directory is at
that root). Moving the checkout does not change the product's contracts.

diK maintains multilingual words and external Wikidata crosswalk evidence;
the canonical local semantic key, if the owner's chosen handoff uses v11, is
`(namespace_id, KQ/KP)` rather than a bare `KQ1001` or a Wikidata QID.
The target source language set is `en fr es de nl sv da nn fi et af it pt`;
historical `no` is retained by diK. WordBench still independently checks
GF/RGL grammar artifacts for each language and any declared realization
bindings. A lexical label, Wikidata lexeme L/S/F or candidate SemantiK plan
cannot substitute for compiled GF artifacts or approved gold output.

The new diK `/0.2` graph-hash-pinned decision profile selects **derived
views only**; it does not authorize any WordBench release, language selection
or RuntimeSet activation. Framework v11 adoption is opt-in under the owner's
existing profile. No GF source, lock, test result or installed binary is
modified by this documentation update.
