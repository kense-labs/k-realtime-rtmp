---- MODULE Contract ----
\* sync: 341259fd9469a4875ee2c6dd53675f322459b304
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@341259f
\* anchor accepted: verification/model.k:5@341259f
\* anchor post: verification/model.k:5@341259f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12,14,15}
Observed == {11,12,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@341259f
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
