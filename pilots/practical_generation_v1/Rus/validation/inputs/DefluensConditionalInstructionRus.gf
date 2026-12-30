-- Ars Magna Defluens: conditional-instruction -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensConditionalInstructionRus of DefluensConditionalInstruction = open SyntaxRus, ParadigmsRus, Prelude in {
  lincat Statement = Utt ;
  lin Realize = let {
    mira : NP = mkNP (mkPN "Мира" feminine animate) ;
    arrive : V = mkV perfective intransitive "прибыть" ;
    wait : V = mkV imperfective transitive "ждать" "жду" "ждёт" "6°b/c" ;
    arrival : Adv = SyntaxRus.mkAdv if_Subj (mkS futureTense (mkCl mira arrive)) ;
    directive : Utt = mkUtt (mkImp wait) ;
  } in lin Utt {s = arrival.s ++ BIND ++ "," ++ directive.s} ;
}
