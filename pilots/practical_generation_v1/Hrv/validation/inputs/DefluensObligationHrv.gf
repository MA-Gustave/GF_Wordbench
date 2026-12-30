-- Ars Magna Defluens: obligation -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensObligationHrv of DefluensObligation =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- Croatian has no must_VV in this RGL. Use the finite second-person modal.
  oper
    must : V = mkV "morati" "moram" "morao" ;
    wait : V = mkV "čekati" "čekam" "čekao" ;
  lin Realize = lin Utt {
    s = must.s ! R.VPres R.Sg R.P2 ++ wait.s ! R.VInf
  } ;
}
