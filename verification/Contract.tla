---- MODULE Contract ----
\* sync: 86daed8b3ee00b70d4817197674d99b2790af0c8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@86daed8
\* anchor accepted: verification/model.k:5@86daed8
\* anchor post: verification/model.k:5@86daed8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,9,10,11,14,15,16,17}
Observed == {8,9,10,11,14,15,16,17}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@86daed8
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
