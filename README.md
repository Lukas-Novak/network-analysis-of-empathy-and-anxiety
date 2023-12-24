# Readme

- Souvisloslost mezi emaptií a úzkostí byly sice zkoumána na úrovni meta-analýz ale 
Přesto je zde mnoho knowlede gapů
- jedním z nich je, že řada studií včetně meta-analýz nerozlišuje mezi pozitivní a negativní 
Empatií navzdory jejich rozlišným behavioránlním, neurálním a fenomenálním korelátům 
- proto děláme my a to tak, že rozložíme empatii na položky (TEQ obsahuje pozitivní 
i negat položky)
- to má taky výhodu v tom, že budeme schopni zachytit unikátní asociace mezi položkami 
A úzkostí neboť se kontroluje vše ostatní
- pokud nějaké položky souvisí s úzkostí pozivitně a některé negativně, tak asi nedává dobrý smysl  
Nechávat s úzkostí korelovat sumární skore ba právě naopak jednotlivé položky – známe případy,
Kdy používání sumárního skore bylo velmi zavádějicí  viz depresivita u žen – Eiko F. 
- implikace pro praksi může být ta, aby klinici při zkoumání souvislosí nekladli důraz na sumární skore
Nýbrž na jednotlivé položky
- možná udělat dvě sítě tj. úzkost jakožto stav a úzkost jakožto rys (možná s různými samply aby bylo 
Více respondentů?) nebo jen z důvodů replikovatelnosti? 
------------------------------------------------------
Aby naše výsledky měly praktický dopad, zkonstruovali jsme Bayesianskou sít´ a cílem bylo zjistit, 
Změna jaké proměnné v síti vyvolá nejvyšší snížení celkové úzkosti. 
Tzn jaká kombinace faktorů nejvíce zvyšuje pravděpodobnost že jedinec bude úzkostí trpět relativně
Často – možná by šlo udělat tabulku pro jednotlivé stupně OASIS a kombinace proměnných. Tabulka 
By vypadala tak, že jednotlivé prediktory by byly ve sloupcích (např. TEQ, alex etc) – spíše by to pro
Praktiky chtělo apku, kam by zadali hodoty pacienta a pokud by si řekli že zaintervenují na kvalitě 
Pacientova partnerského vztahu o kolik to sníží riziko úzkosti – otázka je jestli neopuštíme cíl článku –
Možná jen pro ukázku v textu s empatií tj. pokud zvýšíme empatii jaký efekt to bude mít na úzkost
- další důvod proč děláme Bayese je, že nám poskytuje dělat lepší predikce, tj. jsou situace, kde má 
Lepší predikční schopnost než KNN – viz článek
- v [této studii](https://doi.org/10.1186/s12911-021-01647-y) BN byla superiorní vůči KNN v predikci

## vizualizace site
- https://heinonmatti.github.io/baseline-visu/baseline-networks.html

## proměnné k příp zhrnutí
- KMSS 
- "Kolik máte opravdu blízkých přátel?",
- "Jak často se scházíte s:",
   - Přáteli
   - "Nejbližšími rodinnými příslušníky, kteří s vámi nebydlí?",
   - "Uveďte, prosím, počet osob, na které se můžete obrátit s žádostí o praktickou pomoc.",
- PAQ 
- BFI_N
- Spánek?
 
- promyslet jestli neudělat muže a zeny moderátor neboť:
   1. Možná by to dávalo lepší smysl, než jen zahrnout do modelu jako proměnnou na kterou bychom conditioned on 
   2. je to jediná proměnná, kvůli které nepožíváme GGM nýbrž MGM umožnující zahrnují binary data a kategorické data. Pokud se rozhodneme, že ano jsou dva R balíky: [první](https://jonashaslbeck.com/Groupdifferences-via-Moderation/) a [druhá](https://github.com/tswanson222/modnets)


## Factors Influencing the Relationship Between Empathy and Anxiety

### 1. Association Between Social Anxiety and Affective Empathy
- **Study Findings**: A positive association has been observed between social anxiety and affective empathy (AE). This association varies based on factors such as sex and the type of measures used. It was found to be significant in male samples and in studies using self-report measures.
- **Source**: [Social Anxiety and Empathy: A Systematic Review and Meta-analysis](https://pubmed.ncbi.nlm.nih.gov/33588287/)

### 2. Impact of Stress on Empathy
- **Study Findings**: Stress, which is often linked to anxiety, can influence empathy. In stressful situations, people may become more egocentric due to the uncertainty associated with anxiety. This is particularly evident in socially anxious individuals, where stress enhances cognitive empathy but decreases affective empathy.
- **Source**: [What is the Relationship Between Stress and Empathy?](https://greatergood.berkeley.edu/article/item/what_is_the_relationship_between_stress_and_empathy)

### 3. Emotional Dysregulation's Role in Social Anxiety and Empathic Distress
- **Study Findings**: Emotional dysregulation, difficulty in identifying feelings, and expressive suppression (suppressing emotional expression) significantly impact the relationship between social anxiety and empathic distress. Social anxiety exhibits direct and indirect effects on empathic distress.
- **Source**: [Factors impacting the experience of empathic distress in social anxiety: a path analysis approach](https://pubmed.ncbi.nlm.nih.gov/34913406/)

### Položky TEQ 

- Když je někdo nadšený, mám tendenci být taky nadšený/á.
- Když vidím, jak se s někým zachází neuctivě, znepokojuje mě to.
- Dělá mi radost, když pomáhám ostatním cítit se lépe.
- Když vidím, že je někdo využíván, cítím potřebu jej chránit.
- Z neštěstí druhých se cítím velmi rozrušený/á.
- Když je někdo z mých blízkých šťastný, velmi se mě to dotýká (v pozitivním smyslu).
- Když vidím, že je s druhým člověkem nespravedlivě zacházeno, je mi ho velmi líto.

### Study on Empathy and Anxiety
Empathy correlates with anxiety as a state (measured by the Penn State Worry Questionnaire) with a correlation coefficient of 0.3 on the edge of significance.
- **Source**: [Empathy correlates with anxiety](https://doi.org/10.3389%2Ffnhum.2019.00094)
