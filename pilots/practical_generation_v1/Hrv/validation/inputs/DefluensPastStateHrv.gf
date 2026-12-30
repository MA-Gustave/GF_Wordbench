-- Ars Magna Defluens: past-state -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensPastStateHrv of DefluensPastState =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- SentenceHrv does not realize pastTense; use the copular perfect.
  oper state : Cl = mkCl (mkNP (mkPN "Mira")) (mkAP (mkA "umoran")) ;
  lin Realize = lin Utt {
    s = state.subj ++ R.jesam_Copula.short ! R.Sg ! R.P3
        ++ R.verbAgr state.verb state.a R.CTPast ++ state.compl
  } ;
}
