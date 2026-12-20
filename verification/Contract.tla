---- MODULE Contract ----
\* sync: 35032ce7eb1d46777f0c678f27a7da01887d4c0a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@35032ce
\* anchor accepted: verification/model.k:5@35032ce
\* anchor post: verification/model.k:5@35032ce
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@35032ce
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
