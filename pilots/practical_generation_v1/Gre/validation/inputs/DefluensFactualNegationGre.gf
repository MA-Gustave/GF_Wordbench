-- Ars Magna Defluens: factual-negation -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensFactualNegationGre of DefluensFactualNegation = open SyntaxGre, ParadigmsGre, (L = LexiconGre) in {
  lincat Statement = Utt ;
  lin Realize = mkUtt (mkS negativePol (mkCl (mkNP (mkPN "Μίρα")) L.ready_A)) ;
}
