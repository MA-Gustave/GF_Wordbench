-- Ars Magna Defluens: condition-real -- DRAFT LEXEMES, NOT A GOLD REFERENCE
concrete DefluensConditionRealGre of DefluensConditionReal = open SyntaxGre, ParadigmsGre, (R = ResGre), (S = SentenceGre) in {
  lincat Statement = Utt ;
  -- In an open condition, Greek uses the perfective nonpast without να.
  oper arrivalCondition : Adv =
    let arrive : V = v_VerbNoPassive "φτάνω" "φτάσω" "έφτασα" "έφτανα" "φτάσε" [] ;
        mira : NP = mkNP (mkPN "Μίρα")
    in lin Adv {s = if_Subj.s ++ (arrive.s ! (R.VPres R.Con R.Sg R.P3 R.Active R.Perf))
          ++ (mira.s ! R.Nom).comp} ;
  lin Realize = mkUtt (S.ExtAdvS arrivalCondition (mkS (mkCl (mkNP the_Quant (mkCN (mkN "συσκευή" "συσκευής" "συσκευή" "συσκευή" "συσκευές" "συσκευών" "συσκευές" "συσκευές" feminine))) (v_Verb2Ba "λειτουργώ" "λειτουργήσω" "λειτούργησα" "λειτουργούσα")))) ;
}
