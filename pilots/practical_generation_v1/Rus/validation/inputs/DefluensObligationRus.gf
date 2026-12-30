-- Ars Magna Defluens: obligation -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensObligationRus of DefluensObligation = open SyntaxRus, ParadigmsRus in {
  lincat Statement = Utt ;
  lin Realize = let {
    wait : V = mkV imperfective transitive "ждать" "жду" "ждёт" "6°b/c" ;
  } in mkUtt (mkCl (mkNP youPl_Pron) (mkVP must_VV (mkVP wait))) ;
}
