-- Ars Magna Defluens: factual-present -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensFactualPresentRus of DefluensFactualPresent = open SyntaxRus, ParadigmsRus, (L=LexiconRus) in {
  lincat Statement = Utt ;
  lin Realize = mkUtt (mkCl (mkNP (mkPN "Мира" feminine animate)) (ShortenA L.ready_A)) ;
}
