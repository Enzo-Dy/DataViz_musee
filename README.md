### DataViz_musee

## Démarche

La préparation des données repose sur trois choix principaux. Tout d'abord, lorsqu'un musée affiche un total de 0 entrée, cette valeur est considérée comme une donnée manquante et non comme une année où le musée n'a accueilli aucun visiteur. Ensuite, afin de pouvoir comparer les années correctement, on utilise un périmètre constant. En effet, le nombre de musées qui déclarent leur fréquentation varie selon les années (1 016 en 2019 contre 884 en 2024). On conserve donc uniquement les musées ayant déclaré leurs chiffres pour toutes les années de la période étudiée. Enfin, les évolutions sont présentées sous forme d'indice base 100, avec la première année comme année de référence.

Le tableau de bord est composé de quatre onglets : Évolution des entrées, Payant vs gratuit,  Musées et  Territoires. Dans la barre latérale, l'utilisateur peut choisir une région, puis s'il le souhaite un département, ainsi que la période à étudier et le nombre de musées à afficher dans le classement.

L'onglet Musées présente un classement des établissements les plus fréquentés. Il permet aussi de comparer, selon différentes tranches de fréquentation, la proportion de musées et la proportion de visiteurs qu'ils accueillent. L'onglet  Territoires  permet de comparer l'évolution du nombre d'entrées entre les différentes régions, ou entre les départements lorsqu'une région a été sélectionnée.

## Résultats 

La crise sanitaire a fortement marqué la fréquentation des musées. À périmètre constant, le nombre d'entrées a diminué de 65 % entre 2019 et 2020. La fréquentation est ensuite remontée progressivement et a retrouvé son niveau de 2019 en 2022. En 2024, elle le dépasse finalement de 7 %.

On remarque également que les entrées sont très inégalement réparties entre les musées. Le Louvre en reçoit 8,7 millions et les dix musées les plus fréquentés représentent 45 % du total des entrées. L'Île-de-France concentre également une part importante de la fréquentation, avec environ 59 % des entrées. 

La reprise de la fréquentation ne concerne pas tous les musées de la même manière. Les établissements qui accueillent plus d'un million de visiteurs par an ont retrouvé leur niveau de 2019, mais ne l'ont pas dépassé.

Les résultats varient aussi selon les régions. Certaines connaissent une progression assez importante entre 2019 et 2024, comme la Provence-Alpes-Côte d'Azur et les Pays de la Loire (+17 %), la Bretagne (+13 %) ou encore l'Île-de-France (+10 %). D'autres régions enregistrent au contraire une baisse de leur fréquentation, notamment la Nouvelle-Aquitaine (−7 %) et les Hauts-de-France (−6 %).

Enfin, on constate que la part des entrées gratuites diminue au fil de la période.

## Règles d'intégrité appliquées

Règle 17 – Échelle appropriée : les barres et l'indice partent de 0.

Règle 20 – Pas de double axe : le nombre de musées est dans un graphique séparé de l'indice.

Règle 21 – Base des aires : les aires payant/gratuit sont empilées depuis 0.

Règle 23 – Choix des classes : les tranches de fréquentation ont des seuils ronds et lisibles (5 000, 20 000, 100 000).

Règle 24 – Couleurs cohérentes : bleu = entrées payantes, rose = entrées gratuites, orange = élément mis en avant (Île-de-France, courbe d'indice, part des visiteurs), gris = le reste.

Règle 25 – Référence zéro : ligne de 0 sur l'évolution du nombre d'entrées par territoire, ligne de 100 sur l'indice des entrées ; vert = hausse, rouge = baisse.


### Veuillez trouver le lien pour accéder au l'application: https://dedrymarc.shinyapps.io/MuseesFR/
