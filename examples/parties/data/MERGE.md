# Merge log

Rule. Keep a CHES party when three things are true: ParlGov has its id, a parliamentary vote share, and a CHES left-right score. Drop the row if that election is before 2019, so the vote share is from the same period as the 2024 expert score. Do not impute.

- Rows in the CHES file: 279
- Distinct CHES ids in the ParlGov party file: 305
- CHES ids that match more than one ParlGov party: 21. The kept row is the one with a vote share, then the latest election, then the higher share.
- Parties in the figure: 139, across 28 countries
- Parties left out: 140
- Parliamentary elections in the figure run from 2019-05-26 to 2023-06-25
- Parties where the CHES vote and the ParlGov vote differ by more than 2 points: 41. The figure uses the ParlGov share.

Five parties left out:

- NEOS, Austria. Latest ParlGov parliamentary election is before 2019.
- SDS, Bulgaria. Latest ParlGov parliamentary election is before 2019.
- DB, Bulgaria. No ParlGov party carries this CHES id.
- DPS - Novo nachalo, Bulgaria. No ParlGov party carries this CHES id.
- +E, Italy. ParlGov has the party and no parliamentary vote share.

