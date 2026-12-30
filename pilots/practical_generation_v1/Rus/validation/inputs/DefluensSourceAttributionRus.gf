-- Ars Magna Defluens: source-attribution -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensSourceAttributionRus of DefluensSourceAttribution = open SyntaxRus, ParadigmsRus, (L=LexiconRus) in {
  lincat Statement = Utt ;
  lin Realize = let {
    deviceReady : Cl = mkCl (mkNP the_Quant (mkN "устройство")) (ShortenA L.ready_A) ;
  } in mkUtt (mkCl (mkNP (mkPN "Мира" feminine animate)) L.say_VS (mkS deviceReady)) ;
}
