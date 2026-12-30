-- Ars Magna Defluens: possibility -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensPossibilityRus of DefluensPossibility = open SyntaxRus, ParadigmsRus in {
  lincat Statement = Utt ;
  lin Realize = let {
    return : V = mkV perfective intransitive "вернуться" "вернусь" "вернётся" "3b" ;
  } in mkUtt (mkCl (mkNP (mkPN "Мира" feminine animate)) (mkVP can_VV (mkVP return))) ;
}
