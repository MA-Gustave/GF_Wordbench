-- Ars Magna Defluens: temporal-order -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensTemporalOrderRus of DefluensTemporalOrder = open SyntaxRus, ParadigmsRus in {
  lincat Statement = Utt ;
  lin Realize = let {
    rest : V = mkV imperfective intransitive "отдыхать" "отдыхаю" "отдыхает" "1a" ;
    afterMeeting : Adv = SyntaxRus.mkAdv after_Prep (mkNP the_Quant (mkN "встреча")) ;
  } in mkUtt (mkCl (mkNP (mkPN "Мира" feminine animate)) (mkVP (mkVP rest) afterMeeting)) ;
}
