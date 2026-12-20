---- MODULE Contract ----
\* sync: 2b2d76f096c95da1b77d116424f2a15b4a4ac48a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@2b2d76f
\* anchor accepted: verification/model.k:6@2b2d76f
\* anchor post: verification/model.k:6@2b2d76f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,11,12}
Observed == {7,8,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@2b2d76f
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
