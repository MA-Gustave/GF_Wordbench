-- Ars Magna Defluens: temporal-order -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensTemporalOrderHrv of DefluensTemporalOrder =
  open SyntaxHrv, ParadigmsHrv in {
  lincat Statement = Utt ;
  oper
    meeting : N = mkN {
      snom = "sastanak" ; sgen = "sastanka" ; sdat = "sastanku" ;
      sacc = "sastanak" ; svoc = "sastanče" ; sins = "sastankom" ;
      pnom = "sastanci" ; pgen = "sastanaka" ; pdat = "sastancima" ;
      pacc = "sastanke"
    } masculine ;
    restVerb : V = mkV "odmarati" "odmaram" "odmarao" ;
    restPhrase : VP = mkVP restVerb ;
    rest : VP = restPhrase ** {
      clit = \\_ => "se"
    } ;
  lin Realize = mkUtt (mkCl (mkNP (mkPN "Mira"))
    (mkVP rest (SyntaxHrv.mkAdv (mkPrep "poslije" genitive)
      (mkNP the_Quant (mkCN meeting))))) ;
}
