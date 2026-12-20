---- MODULE Contract ----
\* sync: 58470cad17b1abe0571c08e89e529ba830638a68
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@58470ca
\* anchor accepted: verification/model.k:5@58470ca
\* anchor post: verification/model.k:5@58470ca
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8}
Observed == {6,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@58470ca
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
