-- Ars Magna Defluens: past-event -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensPastEventHrv of DefluensPastEvent =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- SentenceHrv uses the present even with pastTense. Use the perfect instead.
  oper
    arrivalForms : R.VerbForms = table {
      R.VPastPart R.Fem R.Sg | R.VPastPart R.Neutr R.Pl => "stigla" ;
      R.VPastPart R.Neutr R.Sg => "stiglo" ;
      R.VPastPart (R.Masc _) R.Pl => "stigli" ;
      R.VPastPart R.Fem R.Pl => "stigle" ;
      form => R.aeiVerbForms "stići" "stignem" "stigao" ! form
    } ;
    arrival : Cl = mkCl (mkNP (mkPN "Mira")) (mkV arrivalForms) ;
  lin Realize = lin Utt {
    s = arrival.subj ++ R.jesam_Copula.short ! R.Sg ! R.P3
        ++ R.verbAgr arrival.verb arrival.a R.CTPast
  } ;
}
