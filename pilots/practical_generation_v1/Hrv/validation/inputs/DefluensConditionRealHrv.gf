-- Ars Magna Defluens: condition-real -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensConditionRealHrv of DefluensConditionReal =
  open SyntaxHrv, ParadigmsHrv in {
  lincat Statement = Utt ;
  oper
    condition : Adv = SyntaxHrv.mkAdv if_Subj
      (mkS (mkCl (mkNP (mkPN "Mira")) (mkV "stići" "stignem" "stigao"))) ;
    consequence : S = mkS
      (mkCl (mkNP the_Quant (mkCN (mkN "uređaj"))) (mkV "raditi" "radim" "radio")) ;
  lin Realize = lin Utt {
    s = condition.s ++ "," ++ consequence.s
  } ;
}
