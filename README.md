# Validarea luminilor unui autoturism în mers

Proiect CLIPS: Giulia Semeniuc și Larisa Ionica.

## Rulare

1. Extrageți arhiva. Deschideți folderul cu fișierul `go` în VS Code pentru a vedea sau edita fișierele.
2. Din acel folder, porniți interpretorul CLIPS. Dacă este instalat și disponibil în terminal, comanda este `clips`.
3. La promptul CLIPS, scrieți `(batch go)`. Aceasta încarcă fișierele și rulează scenariul s1.

Pentru a rula s2–s6 în aceeași sesiune, schimbați simbolul scenariului din comandă, de exemplu `(AGENT::run-scenario s4)`. Pentru a porni direct cu alt scenariu, modificați ultima linie din `go`.

## Fișiere și măsurători

`DRIVER-AGENT.clp` conține regulile. `maneuverValidityASK.clp` declară manevra. `percepts/s1`–`percepts/s6` conțin câte 35 de cadre.
 
`scenes/s1.md`–`scenes/s6.md` descriu scenariile și listează datele și verdictul așteptat pentru fiecare cadru.

Cu `?*ag-measure-time*` pe TRUE în `headers.clp`, CLIPS afișează câte un `Decision time:` per cadru. Pentru a repeta măsurătorile manual, rulați același scenariu de cinci ori și completați câte un rând de timpi în foaia scenariului din `rezultate/masuratori.xlsx`. Rezultatele experimentului sunt deja incluse.

Rularea autonomă este verificată în CLIPS. Integrarea cu distribuția oficială Tictac 6.12 rămâne de verificat. La integrare, preluați regulile de domeniu, percepțiile și declarația ASK, având grijă ca faptele intermediare să fie eliminate între cadre.
