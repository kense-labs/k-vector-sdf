---- MODULE Contract ----
\* sync: f6742640ad739fcd0d4e3835ce3b1c5584cce4c7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f674264
\* anchor accepted: verification/model.k:5@f674264
\* anchor post: verification/model.k:5@f674264
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,8,12}
Observed == {4,8,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f674264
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
