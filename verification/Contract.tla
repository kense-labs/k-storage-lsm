---- MODULE Contract ----
\* sync: 03b8ff4737dcfb0f14e16b0ff1c4b814cf2df2fd
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@03b8ff4
\* anchor accepted: verification/model.k:5@03b8ff4
\* anchor post: verification/model.k:5@03b8ff4
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,5,6,10,11,12,13,14,15,16,17,18}
Observed == {2,4,5,6,10,11,12,13,14,15,16,17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@03b8ff4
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
