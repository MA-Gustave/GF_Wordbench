-- Ars Magna Defluens: factual-negation -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensFactualNegationRus of DefluensFactualNegation = open SyntaxRus, ParadigmsRus, (L=LexiconRus) in {
  lincat Statement = Utt ;
  lin Realize = mkUtt (mkS negativePol (mkCl (mkNP (mkPN "Мира" feminine animate)) (ShortenA L.ready_A))) ;
}
