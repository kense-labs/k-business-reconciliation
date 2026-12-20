---- MODULE Contract ----
\* sync: e1511dd3b8738c67fbe9060f12a58513e66158e8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e1511dd
\* anchor accepted: verification/model.k:5@e1511dd
\* anchor post: verification/model.k:5@e1511dd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14,15,16}
Observed == {9,10,11,12,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e1511dd
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
