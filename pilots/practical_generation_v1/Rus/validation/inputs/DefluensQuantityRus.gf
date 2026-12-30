-- Ars Magna Defluens: quantity -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensQuantityRus of DefluensQuantity = open SyntaxRus, ParadigmsRus, (L=LexiconRus) in {
  lincat Statement = Utt ;
  lin Realize = let {
    carry : V2 = mkV2 (mkV imperfective transitive "нести" "несу" "несёт" "7b/b") ;
  } in mkUtt (mkCl (mkNP (mkPN "Мира" feminine animate)) carry (mkNP n2_Numeral L.book_N)) ;
}
