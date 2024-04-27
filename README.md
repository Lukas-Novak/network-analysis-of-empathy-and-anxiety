# Readme

## After bootstrapping
- After data will be bootstrapped post-hoc there is need to check the following under the commented tag in the code:
  - Centrality stability plot (tag)
  - corStability (function)
  - centralityPlot (function)
  - Testing differences between nodes in centrality (tag)

## To do
- describe why both total and item level networks are fitted
- add odsis to measures
- think about inroprorating that in some network variables can be present while in others not - just to clarify for a reader
- correct demograptic table i.e. income sort from low to hihg and merge small categories
- add references to the word document

## Article story
- Why are anxiety disorders important to reserach (2 paragraphs)
   - anxiety is strongly linked with many psychological characteristics one of them is empathy
- empathy is (one paragraph)
   - Although recent [meta-analysis](https://doi.org/10.1016/j.janxdis.2023.102795) explored relationship between empathy and anxietey usind results of a large number of studies, authors concluded that results are unbiginous and calling for grether differentiation between empathy facets. To adress this need in the literature, we differentiated the following aspects of empathy: 
   - negative empathy represent
   - positive empathy represent
      -  Studies link empathy with psychological constructs linked with anxiety
   - <u>alexithymia</u>
   - <u>marital satisfaction</u>
      - Although previous reaserach find marital satisfaction and alexithymia to be related negatively and positively to anxiety, it has several limitations: 
   1. problematic measures (e.g. TAS)
   2. absence of differentiation between negative and positive empathy (no study explored how both alexithymia and relathionship satisfaction are related with positive and negative empathy aspects). 
   3. absence of holistic approch i.e. network analysis
      - e.g. we will be able to capture ration of empathy on different aspects of anxiety and vice versa 
   4. Unclear what to target during interventions
      - Althogh previous studies suggested that altering empathy could be a one of the supportive invervention tools in anxiety disorders, it remains unclear what aspect of empathy should be targeted in these supportive interventions what would lead to highest changes in anxiety. This can also be explored using networks. 
- Thus aim of this study was to use network analysis to .... 

https://www.frontiersin.org/articles/10.3389/fpubh.2022.1034119/full#SM1

[Goldbricker](https://cran.r-project.org/web/packages/networktools/networktools.pdf) function can reduce network i.e. remove redundant variables

many studies do not distignush between facets of affective empathy - p/n.despite different neural and behavioral correlates (one parahraph).
existing studies did not investigave a key factors associated with empathy that might affect relationship between empathy and anxiety. One of these factors are alexithymia and satisfaction in romantic relatioinhip. Especially these two psychological constructs migt affect the link between empathy and anxiety. (one paragraph).

To make analysis more fancy we might create:
- 1) network only from empathy, anxiety and alexithymia
- 2) network only from empathy, anxiety and relationship satisfaction 
- 3) network only from empathy, anxiety, alexithymia and relationship satisfaction 
- 4) GAD using only the most central symptoms identified in the previous graphs (as use of all symptoms is not recommended see Sacha paper on COVID)

Alaternatively: 
- 1) Network with everything (with identification of most important sympltoms), however separately for:
      - Males
      - Females 
- 2) GAD from these most important symptoms (Males and females together)


## Methods 

### Network analysis 
   We also calculated strength centrality of a network.

### Implications for practice 

## Philosophy

- Souvisloslost mezi emaptií a úzkostí byly sice zkoumána na úrovni meta-analýz ale 
Přesto je zde mnoho knowlede gapů
- jedním z nich je, že řada studií včetně meta-analýz nerozlišuje mezi pozitivní a negativní 
Empatií navzdory jejich rozlišným behavioránlním, neurálním a fenomenálním korelátům 
- proto děláme my a to tak, že rozložíme empatii na položky (TEQ obsahuje pozitivní i negat položky)
- dále z předešlé literatury není zřejmé how these two different aspects of empathy might affect another variables related with anexiety. These variables were identified by past research as related to processing of emotions of others and are therefore suitable candidates for further exploration (toto by chtělo ještě lépe zdůvodnit). witch are related with anxiety such as marital satistfaction, alexithymia.  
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




