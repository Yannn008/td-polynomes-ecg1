#set page(paper: "a4", margin: (x: 2cm, y: 2.1cm), numbering: "1 / 1")
#set text(lang: "fr", region: "FR", size: 10.5pt, font: "Libertinus Serif")
#set par(justify: true, leading: 0.6em)

#let deg = math.op("deg")
#let accent = rgb("#1f4e79")
#let soft = rgb("#eef3f9")

#let exoheader(num, title, tag) = block(above: 1.35em, below: 0.75em, width: 100%)[
  #block(fill: accent, inset: (x: 9pt, y: 5.5pt), radius: 3pt, width: 100%)[
    #text(fill: white, weight: "bold", size: 11.5pt)[Exercice #num — #title] #h(1fr) #text(fill: white.lighten(35%), size: 9pt, style: "italic")[#tag]
  ]
]

#let boxbody(body) = block(fill: soft, stroke: (left: 2.5pt + accent), inset: 11pt, radius: 3pt, width: 100%)[#body]

#align(center)[
  #text(size: 19pt, weight: "bold", fill: accent)[Travaux dirigés — Polynômes]
  #v(3pt)
  #text(size: 12pt)[ECG 1 · Mathématiques approfondies · Premier semestre]
  #v(2pt)
  #text(size: 10pt, style: "italic")[Durée indicative : 2 h — aucun document, aucune calculatrice]
  #v(8pt)
]

#boxbody[
  *Objectifs et cadre du TD.* Ce TD mobilise l'intégralité du chapitre « Polynômes » du programme de première année, maths approfondies (arrêté du 5 janvier 2021, BO spécial n° 1 du 11 février 2021) : ensemble $RR[X]$ et degré, division euclidienne, multiples et diviseurs, racines et ordre de multiplicité, trinômes du second degré, formule de Taylor pour un polynôme, factorisation dans $RR[X]$, avec un exercice d'informatique (Python) en lien avec le chapitre. L'exercice 6 est adapté de l'exercice 2 du sujet ECRICOME 2024 de mathématiques approfondies, recentré sur le programme du premier semestre. Les nombres complexes étant hors programme, aucune question ne les utilise.
]

== Rappels de cours essentiels

#boxbody[
  #grid(columns: (1fr, 1fr), gutter: 14pt,
  [
    + $deg(0) = -infinity$ ; pour $P, Q != 0$ : $deg(P Q) = deg P + deg Q$ et $deg(P + Q) <= max(deg P, deg Q)$, avec égalité si $deg P != deg Q$.
    + *Division euclidienne* : pour tous $P, B$ avec $B != 0$, il existe un unique couple $(Q, R)$ tel que $P = B Q + R$ avec $R = 0$ ou $deg R < deg B$.
    + $a$ est *racine* de $P$ si et seulement si $(X - a)$ divise $P$. Un polynôme non nul de degré $n$ admet au plus $n$ racines distinctes.
  ],
  [
    + $a$ est racine de *multiplicité* $m >= 1$ si et seulement si $P = (X - a)^m Q$ avec $Q(a) != 0$, ce qui équivaut à $P(a) = P'(a) = dots = P^((m-1))(a) = 0$ et $P^((m))(a) != 0$.
    + *Formule de Taylor* pour $P in RR_n [X]$ et $a in RR$ : $ P = sum_(k=0)^n (P^((k))(a)) / k! (X - a)^k $
    + *Factorisation dans $RR[X]$* : tout polynôme se décompose en produit de polynômes de degré 1 et de trinômes irréductibles (de discriminant strictement négatif).
  ])
]

== Exercices

#exoheader(1, "Échauffement : degré et opérations", "échauffement")

+ *Vrai ou faux ?* Justifier brièvement chaque réponse par un argument ou un contre-exemple.
  + Si $deg P = deg Q$, alors $deg(P + Q) = deg P$.
  + Si $P, Q$ sont non nuls, alors $deg(P Q) = deg P + deg Q$.
  + Si $a$ est racine de $P$, alors $a$ est racine de $P'$.
  + Tout polynôme de degré pair admet au moins une racine réelle.
  + Si $P(a) = 0$ et $P'(a) = 0$, alors $(X - a)^2$ divise $P$.
+ Soit $P = (X^2 - 3X + 2)^5 (X + 1)$. Sans développer $P$, donner son degré, son coefficient dominant, puis l'ensemble de ses racines réelles avec leurs ordres de multiplicité.

#exoheader(2, "Divisions euclidiennes et restes", "technique")

+ Poser la division euclidienne de $A = 2X^4 - 3X^3 + X^2 + 5$ par $B = X^2 - 2X + 1$ (quotient et reste).
+ Sans effectuer la division, déterminer le reste de la division euclidienne de $P = X^5 + 2X^4 - 3X + 1$ par $(X - 1)(X + 2)$.
+ Soit $n$ un entier naturel non nul. Déterminer le reste de la division euclidienne de $X^n$ par $(X - 1)(X + 1)$ ; la discussion dépendra de la parité de $n$.
+ Déterminer le reste de la division euclidienne de $Q = X^4 + X^2 + 1$ par $(X - 1)^2$.

#exoheader(3, "Racines et multiplicité", "technique")

+ Soit $P = X^4 - 3X^3 - 2X^2 + 12X - 8$.
  + Montrer que $2$ est racine de $P$.
  + Déterminer l'ordre de multiplicité de la racine $2$ (on pourra utiliser soit la factorisation, soit les dérivées successives).
  + En déduire la factorisation complète de $P$ dans $RR[X]$.
+ Soit $Q = X^5 - 3X^4 + 4X - 2$. Montrer que $1$ est racine de $Q$ et déterminer son ordre de multiplicité.
+ Déterminer les réels $a$ pour lesquels $1$ est racine *multiple* (d'ordre au moins 2) du polynôme $P_a = X^3 - 3X + a$, puis préciser l'ordre de multiplicité obtenu.

#exoheader(4, "Formule de Taylor pour un polynôme", "méthode")

+ Écrire $P = X^4 + 2X^3 - 3X + 5$ sous la forme $P = sum_(k=0)^4 c_k (X - 1)^k$, en calculant les $c_k$ à l'aide de la formule de Taylor. Vérifier le résultat en redéveloppant.
+ Soit $Q = X^4 - 2X^3 + 2X - 1$. Montrer que $(X - 1)^2$ divise $Q$, puis factoriser complètement $Q$ dans $RR[X]$.
+ Déterminer le polynôme $P in RR_2 [X]$ tel que $P(1) = 2$, $P'(1) = 3$ et $P''(1) = 4$.
+ Soit $P in RR[X]$ et $a in RR$.
  + Montrer que le reste de la division euclidienne de $P$ par $(X - a)$ est $P(a)$.
  + Montrer que le reste de la division euclidienne de $P$ par $(X - a)^2$ est $P(a) + P'(a)(X - a)$.

#exoheader(5, "Factorisation dans R[X]", "technique")

+ Factoriser dans $RR[X]$ les trois polynômes suivants :
  $ X^4 - 1, quad X^4 + 1, quad X^4 + X^2 + 1 $
  (on pourra faire apparaître une différence de deux carrés).
+ Montrer que $-1$ est racine de $P = 2X^3 - X^2 - 5X - 2$, puis factoriser $P$ complètement dans $RR[X]$.
+ Montrer que pour tout entier $n >= 1$, le polynôme $(X - 1)$ divise $X^n - 1$.
+ Soient $P in RR[X]$ et $a in RR$. Montrer que $(X - a)$ divise $P(X) - P(a)$.
+ Soit $P in RR[X]$. Montrer que $(X - 1)^2$ divise $P(X) - P(1) - P'(1)(X - 1)$.

#exoheader(6, "Polynômes d'interpolation", "type concours · d'après ECRICOME 2024")

Dans cet exercice, $n$ désigne un entier naturel et $x_0, x_1, dots, x_n$ des réels deux à deux distincts.

*Partie A — un lemme fondamental*

+ Montrer, par récurrence sur $n$, qu'un polynôme non nul de degré au plus $n$ admet au plus $n$ racines réelles distinctes.
  *Indication :* si $a$ est racine de $P$, utiliser la division euclidienne de $P$ par $(X - a)$.
+ En déduire que si deux polynômes $P$ et $Q$ de degré au plus $n$ coïncident en $n + 1$ points distincts, alors $P = Q$.

*Partie B — un exemple explicite*

On prend $n = 2$ et $x_0 = -1$, $x_1 = 1$, $x_2 = 2$.

+ Déterminer les polynômes $L_0, L_1, L_2$ de $RR_2 [X]$ tels que $L_i (x_j) = 1$ si $i = j$ et $L_i (x_j) = 0$ sinon (pour tous $i, j in {0, 1, 2}$).
+ Montrer que $L_0 + L_1 + L_2 = 1$.
+ Déterminer le polynôme $P$ de $RR_2 [X]$ tel que $P(-1) = 0$, $P(1) = 1$ et $P(2) = 6$, puis retrouver ce résultat à l'aide des polynômes $L_0, L_1, L_2$.
+ Montrer que si $P in RR_2 [X]$ vérifie $P(-1) = P(1) = P(2)$, alors $P$ est constant.

#exoheader(7, "Python : évaluer et analyser un polynôme", "informatique")

Un polynôme $P = a_n X^n + dots + a_1 X + a_0$ de $RR_n [X]$ est représenté en Python par la liste de ses coefficients, du degré le plus bas au degré le plus haut : `P = [a0, a1, ..., an]`.

+ Écrire une fonction `evalue(P, x)` qui renvoie $P(x)$ par la méthode naïve consistant à calculer chaque puissance $x^k$ et chaque terme $a_k x^k$. Combien de multiplications effectue-t-elle (à un facteur constant près) en fonction du degré ?
+ La *méthode de Hörner* réécrit $P$ sous la forme :
  $ P = a_0 + X (a_1 + X (a_2 + dots + X(a_(n-1) + X a_n) dots)) $
  + Écrire une fonction `horner(P, x)` mettant en œuvre cette méthode.
  + Justifier qu'elle n'effectue que $n$ multiplications et $n$ additions pour un polynôme de degré $n$, puis vérifier sur l'exemple $P = 2X^3 - X^2 - 5X - 2$ que `horner` et `evalue` renvoient la même valeur en $x = 2$.
+ Écrire une fonction `multiplicite(P, a)` qui renvoie l'ordre de multiplicité de $a$ comme racine de $P$ (on supposera que $P$ est à coefficients entiers et que $a$ est un entier, et on testera l'annulation exacte). On pourra écrire au préalable une fonction `derivee(P)` renvoyant la liste des coefficients de $P'$.

#exoheader(8, "Pour aller plus loin", "approfondissement")

Soit $P$ un polynôme de $RR[X]$ tel que :
$ forall X in RR, quad P(X + 2) - 2 P(X + 1) + P(X) = 0 $

Montrer que $P$ est un polynôme affine, c'est-à-dire de la forme $P = a X + b$ avec $a, b in RR$.
*Indication :* on pourra introduire $R = P(X + 1) - P(X)$ et montrer successivement que $R$ est constant, puis que $P - R X$ est constant.

== Indications et éléments de réponse

#exoheader("·", "Indications et éléments de réponse", "à consulter après recherche")

*Exercice 1.*
+ a) *Faux* : $X^2 + (-X^2 + 1) = 1$. Le résultat n'est garanti que si $deg P != deg Q$. b) *Vrai* : le coefficient dominant de $P Q$ est le produit des coefficients dominants, non nul. c) *Faux* : $P = (X - 1)^2$ et $a = 1$. d) *Faux* : $P = X^2 + 1$. e) *Vrai* : $P = (X - a)^2 Q$ avec $Q(a) = P''(a) slash 2 != 0$ (ou par unicité de la division euclidienne).
+ $deg P = 15$, coefficient dominant $1$ ; racines : $1$ et $2$, chacune de multiplicité $5$, et $-1$, de multiplicité $1$.

*Exercice 2.*
+ $A = (X^2 - 2X + 1)(2X^2 + X + 1) + (X + 4)$ : quotient $2X^2 + X + 1$, reste $X + 4$.
+ Le reste $R$ est de degré $<= 1$ : $R = alpha X + beta$. En évaluant $P = (X - 1)(X + 2) S + R$ en $1$ et $-2$ : $P(1) = 1$, $P(-2) = 7$, d'où $alpha + beta = 1$ et $-2 alpha + beta = 7$, soit $R = -2X + 3$.
+ $R = alpha X + beta$ avec $R(1) = 1$ et $R(-1) = (-1)^n$. Si $n$ est pair : $R = 1$ ; si $n$ est impair : $R = X$.
+ Par Taylor en $1$ (exercice 4, question 4) : $R = Q(1) + Q'(1)(X - 1) = 3 + 6(X - 1) = 6X - 3$.

*Exercice 3.*
+ $P(2) = 16 - 24 - 8 + 24 - 8 = 0$. Ordre de multiplicité $2$ : on trouve $P = (X - 2)^2 (X^2 + X - 2)$ et $X^2 + X - 2$ pris en $2$ vaut $4 != 0$ (ou : $P'(2) = P''(2) = 0$ et $P'''(2) != 0$). Factorisation : $P = (X - 2)^2 (X + 2)(X - 1)$.
+ $Q(1) = 0$ et $Q'(1) = 5 - 12 + 4 = -3 != 0$ : la racine $1$ est simple.
+ $P_a (1) = a - 2$ et $P_a '(1) = 0$ : il faut et il suffit que $a = 2$. Alors $P''_2 (1) = 6 != 0$ : $1$ est racine double exactement, et $P_2 = (X - 1)^2 (X + 2)$.

*Exercice 4.*
+ $c_k = P^((k))(1) slash k!$ donne $P = 5 + 7(X - 1) + 12(X - 1)^2 + 6(X - 1)^3 + (X - 1)^4$.
+ $Q(1) = 0$ et $Q'(1) = 0$, donc $(X - 1)^2$ divise $Q$ (multiplicité au moins 2). La division euclidienne donne $Q = (X - 1)^2 (X^2 - 1) = (X - 1)^3 (X + 1)$.
+ Par Taylor en $1$ : $P = 2 + 3(X - 1) + 2(X - 1)^2 = 2X^2 - X + 1$.
+ a) $P = (X - a) S + R$ avec $deg R < 1$, donc $R$ constant, et $R = P(a)$. b) Le reste $R$ vérifie $deg R < 2$, et $R(a) = P(a)$, $R'(a) = P'(a)$ (car $(X - a)^2 S$ s'annule doublement en $a$) ; le polynôme $P(a) + P'(a)(X - a)$ convient et l'unicité conclut.

*Exercice 5.*
+ $X^4 - 1 = (X - 1)(X + 1)(X^2 + 1)$ ; $X^4 + 1 = (X^2 + 1)^2 - 2X^2 = (X^2 + sqrt(2) X + 1)(X^2 - sqrt(2) X + 1)$ ; $X^4 + X^2 + 1 = (X^2 + 1)^2 - X^2 = (X^2 + X + 1)(X^2 - X + 1)$. Les trois trinômes obtenus ont un discriminant strictement négatif : la décomposition est terminée.
+ $P(-1) = 0$, puis $P = (X + 1)(2X^2 - 3X - 2) = (X + 1)(2X + 1)(X - 2)$.
+ $1$ est racine de $X^n - 1$, donc $(X - 1)$ divise $X^n - 1$.
+ Le polynôme $X ↦ P(X) - P(a)$ s'annule en $a$, donc $(X - a)$ le divise.
+ Par Taylor en $1$, $P(X) - P(1) - P'(1)(X - 1)$ est un polynôme dont les deux premiers coefficients en $(X - 1)$ sont nuls, donc $(X - 1)^2$ le divise.

*Exercice 6.*
+ Initialisation ($n = 0$) : un polynôme constant non nul n'a pas de racine. Hérédité : si $a$ est racine de $P$ de degré $<= n + 1$, la division euclidienne par $(X - a)$ donne $P = (X - a) Q$ avec $Q$ de degré $<= n$, et toute autre racine de $P$ est racine de $Q$, qui en admet au plus $n$ par hypothèse de récurrence.
+ Le polynôme $P - Q$ est de degré au plus $n$ et admet $n + 1$ racines distinctes : par la question 1, il est nul.
+ $L_0 = ((X - 1)(X - 2)) / 6$, $L_1 = -((X + 1)(X - 2)) / 2$, $L_2 = ((X + 1)(X - 1)) / 3$.
+ $S = L_0 + L_1 + L_2$ est de degré $<= 2$ et vaut $1$ en $-1$, $1$ et $2$ : trois valeurs distinctes, donc $S - 1$ a trois racines et est nul.
+ Résolution directe : $P = (3X^2 + X - 2) / 2$. Avec la base $(L_0, L_1, L_2)$ : $P = 0 dot L_0 + 1 dot L_1 + 6 dot L_2$, et on retrouve $P = L_1 + 6 L_2 = (3X^2 + X - 2) / 2$.
+ $P - P(-1)$ admet trois racines distinctes $-1$, $1$, $2$ tout en étant de degré $<= 2$ : il est nul.

*Exercice 7.* Références de code :
+ ```
  def evalue(P, x):
      s = 0
      for k in range(len(P)):
          s = s + P[k] * x**k
      return s
  ```
  De l'ordre de $2n$ multiplications ($x^k$ coûte $k$ multiplications par multiplications répétées) : coût quadratique.
+ ```
  def horner(P, x):
      s = P[-1]
      for k in range(len(P) - 2, -1, -1):
          s = s * x + P[k]
      return s
  ```
  À chaque itération, une multiplication et une addition : $n$ multiplications et $n$ additions pour un degré $n$, coût linéaire. Vérification : pour `P = [-2, -5, -1, 2]`, on obtient `horner(P, 2) = evalue(P, 2) = 0`, ce qui confirme que $2$ est racine (cf. exercice 5).
+ ```
  def derivee(P):
      return [k * P[k] for k in range(1, len(P))]

  def multiplicite(P, a):
      m = 0
      while evalue(P, a) == 0 and len(P) > 1:
          P = derivee(P)
          m += 1
      return m
  ```
  (Pour rester dans l'esprit du programme, on suppose l'annulation exacte ; en pratique, on testera `abs(evalue(P, a)) < 1e-12`.)

*Exercice 8.* En posant $R(X) = P(X + 1) - P(X)$, l'hypothèse se réécrit $R(X + 1) = R(X)$ pour tout $X$, donc $R(X + 1) - R(X) = 0$ a une infinité de racines : $R$ est constant, $R = c$. Si $c = 0$, $P$ est constant. Sinon, $S = P - c X$ vérifie $S(X + 1) = S(X)$ pour tout $X$, donc le polynôme $S(X + 1) - S(X)$ est identiquement nul : $S$ est constant, $S = b$, et $P = c X + b$. Réciproquement, tout polynôme affine convient.
