-- Ars Magna Defluens: possibility -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensPossibilityHrv of DefluensPossibility =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- Croatian has no can_VV in this RGL. Combine the finite modal and infinitive.
  oper
    subject : Utt = mkUtt (mkNP (mkPN "Mira")) ;
    canForms : R.VerbForms = table {
      R.VPres R.Sg R.P1 | R.VPres R.Pl R.P3 => "mogu" ;
      form => R.aeiVerbForms "moći" "možem" "mogao" ! form
    } ;
    returnVerb : V = mkV "vratiti" "vratim" "vratio" ;
  lin Realize = lin Utt {
    s = subject.s ++ "se" ++ canForms ! R.VPres R.Sg R.P3
        ++ returnVerb.s ! R.VInf
  } ;
}
