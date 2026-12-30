-- Ars Magna Defluens: future-reference -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensFutureReferenceRus of DefluensFutureReference = open SyntaxRus, ParadigmsRus in {
  lincat Statement = Utt ;
  lin Realize = let {
    return : V = mkV perfective intransitive "вернуться" "вернусь" "вернётся" "3b" ;
  } in mkUtt (mkS futureTense (mkCl (mkNP (mkPN "Мира" feminine animate)) return)) ;
}
