-- Ars Magna Defluens: prohibition -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensProhibitionHrv of DefluensProhibition =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- Croatian uses nemoj with the infinitive for this negative command.
  oper wait : V = mkV "čekati" "čekam" "čekao" ;
  lin Realize = lin Utt {
    s = "nemoj" ++ wait.s ! R.VInf ++ "!"
  } ;
}
