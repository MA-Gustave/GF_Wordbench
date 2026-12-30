-- Ars Magna Defluens: location -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensLocationRus of DefluensLocation = open SyntaxRus, ParadigmsRus, (L=LexiconRus), (R=ResRus) in {
  lincat Statement = Utt ;
  lin Realize = let {
    house : NP = mkNP the_Quant L.house_N ;
    location : Comp = mkComp (SyntaxRus.mkAdv in_Prep house) ;
    -- A plain present locative uses the zero copula.
    locative : Comp = location ** {cop = R.EllCopula} ;
  } in mkUtt (mkCl (mkNP (mkPN "Мира" feminine animate)) (mkVP locative)) ;
}
