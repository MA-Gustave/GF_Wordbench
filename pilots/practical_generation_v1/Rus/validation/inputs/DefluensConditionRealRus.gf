-- Ars Magna Defluens: condition-real -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensConditionRealRus of DefluensConditionReal = open SyntaxRus, ParadigmsRus, Prelude in {
  lincat Statement = Utt ;
  lin Realize = let {
    mira : NP = mkNP (mkPN "Мира" feminine animate) ;
    arrive : V = mkV perfective intransitive "прибыть" ;
    work : V = mkV imperfective intransitive "работать" "работаю" "работает" "1a" ;
    arrival : Adv = SyntaxRus.mkAdv if_Subj (mkS futureTense (mkCl mira arrive)) ;
    consequence : Utt = mkUtt (mkCl (mkNP the_Quant (mkN "устройство")) work) ;
  } in lin Utt {s = arrival.s ++ BIND ++ "," ++ consequence.s} ;
}
