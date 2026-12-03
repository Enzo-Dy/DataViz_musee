
## Règle 17 – Échelle appropriée (base des barres)

**Problème.** Dans un diagramme en barres, c'est la longueur de la barre qui porte l'information. Si l'axe ne commence pas à zéro, la longueur affichée n'est plus proportionnelle à la valeur.

**Conséquences.** Les écarts sont exagérés : deux valeurs de 95 et 100 peuvent sembler comme très différentes (le 100 semble etre le double du 95 %,) Le lecteur surestime la différence

**Corrections.**
- Faire partir l'axe des barres de 0.


## Règle 18 – Type de graphique adapté

**Problème.** Le type de graphique choisi n'est pas adapté pour le type de données. 

**Conséquences.** Le lecteur doit faire un effort pour décoder. Le graphique donne l'impression d'une continuité des valeurs

**Corrections.** Identifier le type de données pour choisir le bon graphique :
- évolution dans le temps = courbe 
- comparaison de catégories = barres  
- relation entre deux variables = nuage de points 
- distribution = histogramme ou boîte à moustaches


## Règle 19 – Qualité de la palette continue

**Problème.** Une palette possède trop de couleurs

**Conséquences.** L'œil voit des frontières qui n'existent pas dans les données, certaines zones semblent plus importantes que d'autres alors que l'écart de valeur est le même.

**Corrections.**
- Utiliser des gradients de couleurs et faire attention à l'accéssibilité (daltonisme)

## Règle 20 – Éviter les doubles axes

**Problème.** Deux séries de grandeurs ou d'unités différentes partagent le même espace avec un axe à gauche et un axe à droite.

**Conséquences.** Le lecteur compare des niveaux et des pentes qui ne sont pas comparables.

**Corrections.**
- Deux graphiques séparés, alignés sur le même axe horizontal.
- Un nuage de points si on souhaite étudier la relation entre les deux variables.

## Règle 21 – Base des aires

**Problème.** Un graphique en aires ne commence pas à 0.

**Conséquences.** Avec une base tronquée, la surface n'est plus proportionnelle à la valeur et l'ampleur est gonflée.

**Corrections.**
- Appliquer la même rigueur que pour les barres : base à 0.


## Règle 22 – Rapport hauteur/largeur cohérent

**Problème.** Les proportions de la figure (très large et plate, ou très haute et étroite) changent l'apparence des courbes.

**Conséquences.** Une figure étirée en hauteur dramatise une hausse modeste. Une figure écrasée fait paraître une évolution forte comme stable.

**Corrections.**
- Choisir des proportions qui rendent les courbes lisibles
- Garder les mêmes dimensions et les mêmes échelles pour des graphiques que l'on compare.


## Règle 23 – Qualité des classes d'histogramme

**Problème.** Le nombre ou la largeur des classes d'un histogramme est mal choisi.

**Conséquences.** Trop peu de classes : la forme de la distribution disparaît  Trop de classes :  Des pics et des creux qui semblent significatifs alors qu'ils ne le sont peut être pas.

**Corrections.**
-Choisir le bon nombre de classes
-  indiquer la largeur des classes, ou permettre à l'utilisateur de la modifier dans un outil interactif.


## Règle 24 – Cohérence des couleurs catégorielles

**Problème.** Changer la couleur d'une barre peut lui donner une importance qui n'est pas justifié et plus de rendre confuse la lecture du graphique.

**Conséquences.** Le lecteur associe à tort des éléments de même couleur et prête une importance particulière à un élément simplement parce qu'il est coloré. Une mise en avant non expliquée oriente l'interprétation.

**Corrections.**
- Fixer une correspondance catégorie = une couleur pour tout le document ou tout le tableau de bord, 
- Réserver une couleur pour mettre en avant quelquechose , et expliquer ce qui est mis en évidence.

## Règle 25 – Référence zéro pour les valeurs divergentes

**Problème.** Des valeurs qui peuvent être positives ou négatives sont tracées sans que la ligne de zéro soit visible.

**Conséquences.** Le lecteur ne distingue pas immédiatement les gains et les pertes et peut prendre une faible baisse pour une hausse, ou l'inverse.

**Corrections.**
- Tracer explicitement une ligne de zéro (ou de la valeur de référence, par exemple 100 pour un indice), plus marquée que la grille.
- Prendre un axe symétrique autour de zéro pour que hausses et baisses soient comparables.
