-- Ars Magna Defluens: conditional-instruction -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensConditionalInstructionGre of DefluensConditionalInstruction = open SyntaxGre, ParadigmsGre, (R = ResGre) in {
  lincat Statement = Utt ;
  -- In an open condition, Greek uses the perfective nonpast without να.
  oper arrivalCondition : Adv =
    let arrive : V = v_VerbNoPassive "φτάνω" "φτάσω" "έφτασα" "έφτανα" "φτάσε" [] ;
        mira : NP = mkNP (mkPN "Μίρα")
    in lin Adv {s = if_Subj.s ++ (arrive.s ! (R.VPres R.Con R.Sg R.P3 R.Active R.Perf))
          ++ (mira.s ! R.Nom).comp} ;
  lin Realize = mkUtt (mkImp (mkVP (mkVP (v_VerbNoPassive "περιμένω" "περιμένω" "περίμενα" "περίμενα" "περίμενε" [])) arrivalCondition)) ;
}
