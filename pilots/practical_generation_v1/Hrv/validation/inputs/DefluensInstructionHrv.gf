-- Ars Magna Defluens: instruction -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensInstructionHrv of DefluensInstruction =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv), Predef in {
  lincat Statement = Utt ;
  -- The RGL has no imperative forms. For this regular -ati verb, use -aj.
  oper wait : V = mkV "čekati" "čekam" "čekao" ;
  lin Realize = lin Utt {
    s = (Predef.tk 2 (wait.s ! R.VInf) + "j") ++ "!"
  } ;
}
