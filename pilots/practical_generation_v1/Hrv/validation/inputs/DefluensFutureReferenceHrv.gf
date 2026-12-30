-- Ars Magna Defluens: future-reference -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensFutureReferenceHrv of DefluensFutureReference =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- The RGL has no future tense. Use the future auxiliary with the infinitive.
  oper
    subject : Utt = mkUtt (mkNP (mkPN "Mira")) ;
    returnVerb : V = mkV "vratiti" "vratim" "vratio" ;
  lin Realize = lin Utt {
    s = subject.s ++ "će" ++ "se" ++ returnVerb.s ! R.VInf
  } ;
}
