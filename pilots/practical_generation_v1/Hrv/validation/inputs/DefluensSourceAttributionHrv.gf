-- Ars Magna Defluens: source-attribution -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensSourceAttributionHrv of DefluensSourceAttribution =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv) in {
  lincat Statement = Utt ;
  -- Construct the embedded assertion, with the copula following da.
  oper
    attribution : S = mkS (mkCl (mkNP (mkPN "Mira")) (mkV "kazati" "kažem" "kazao")) ;
    assertion : Cl = mkCl (mkNP the_Quant (mkCN (mkN "uređaj"))) (mkAP (mkA "spreman")) ;
  lin Realize = lin Utt {
    s = attribution.s ++ that_Subj.s ++ R.verbAgr assertion.verb assertion.a R.CTPres
        ++ assertion.subj ++ assertion.compl
  } ;
}
