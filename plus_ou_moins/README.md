# plus_ou_moins

## Partie 1

- Quelle est la structure racine de la réponse ? (un objet ? une liste ? quels champs ?)
  - objet
- Quels champs d'un produit vous sont réellement utiles pour ce jeu ? (Indice : vous n'avez pas besoin de tout modéliser.)
  - id, title, price et thumbnail
- Combien de produits récupérez-vous d'un coup, et comment évitez-vous de rappeler l'API à chaque tour ? (pensez au paramètre limit)
  - J'appelle la totalité des produits, et je rappelle l'api une fois que tous les produits sont tombé au moins une fois
- Où placeriez-vous : l'appel réseau, la logique « le joueur a gagné/perdu », l'affichage ? (3 couches distinctes)
  - l'appel réseau se trouve dans le dossier services/, le gameManager se trouve dans le dossier provider/, l'affichage se trouve dans le dossier widgets/ 

## Partie 2

- Qu'est-ce qu'une union Freezed vous apporte ici par rapport à 4 champs booléens dans une seule classe ? Que se passerait-il si isLoading == true et isGameOver== true en même temps ?
  - Une union Freezed permet d'eviter que isLoading == true et isGameOver == true. Chaque état est unique, et impossible d'avoir 2 états différents en même temps, ce qui permet d'eviter futurs soucis

## Screens

- En jeu

![en_jeu](./assets/en_jeu.png)

- GameOver

![gameover](./assets/gameover.png)

- Erreur

![erreur](./assets/erreur.png)



