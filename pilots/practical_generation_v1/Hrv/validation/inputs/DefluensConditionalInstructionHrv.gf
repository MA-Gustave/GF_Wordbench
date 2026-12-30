-- Ars Magna Defluens: conditional-instruction -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensConditionalInstructionHrv of DefluensConditionalInstruction =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv), Predef in {
  lincat Statement = Utt ;
  oper
    condition : Adv = SyntaxHrv.mkAdv if_Subj
      (mkS (mkCl (mkNP (mkPN "Mira")) (mkV "stići" "stignem" "stigao"))) ;
    wait : V = mkV "čekati" "čekam" "čekao" ;
  lin Realize = lin Utt {
    s = condition.s ++ "," ++ (Predef.tk 2 (wait.s ! R.VInf) + "j") ++ "!"
  } ;
}
