-- Ars Magna Defluens: factual-negation -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensFactualNegationHrv of DefluensFactualNegation =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- Use the negative form of the copula instead of prefixing ne to je.
  oper state : Cl = mkCl (mkNP (mkPN "Mira")) (mkAP (mkA "spreman")) ;
  lin Realize = lin Utt {
    s = state.subj ++ R.jesam_Copula.negative ! R.Sg ! R.P3 ++ state.compl
  } ;
}
