# plus_ou_moins

## Partie 1

- Si vous aviez mis le http.get directement dans votre contrôleur au TP1, que devriez-vous réécrire ici ? Qu'est-ce que l'interface vous a fait gagner ?
  - On aurait du réecrire toute la partie récupération et transformation de données de l'api. L'interface permet de dissimuler la récupération des données. Le controller s'en fiche de savoir comment on les récupére, il veut uniquement les données à la fin. L'intéret des interfaces est donc d'avoir des fonctionnements différents mais un même résultat.

## Partie 3

- Qu'est-ce qui est persistant ici, et qu'est-ce qui ne l'est pas (le score courant ? la liste desproduits) ?
  - On persiste le meilleur score. La liste des produits est rechargé à chaque fois.
- SharedPreferences est-il adapté pour stocker toute la liste des produits ? Pourquoi ? (etqu'utiliseriez-vous sinon — SQLite, Hive… ?)
  - Non, car la liste est trop grande pour l'utiliser intelligement. Une bdd sqlite peut suffire.

## Partie 4

| | TP1 (API) | TP2 (Local) |
|-|-|-|
|Disponibilité| Fonctionne uniquement avec wifi, sans quoi on a pas de données | Fonctionne mieux avec wifi pour la récupération des images, mais jouables sans |
| Fraicheur des données | Données récupérés à l'ouverture du jeu | On doit recharger manuellement les données en cas de mis à jour |
| Performance | Temps de chargement pour l'appel API | Quasiment instantané |
| Taille de l'app | 140Mo | 176Mo |
| Persistance | Rien | Le meilleur score |
- Cas d'usage
  - Je choisirais principalement la version avec l'api, tout en ajoutant la fonctionnalité du meilleur score de la version local. Afin d'avoir des données fraiches et toujours présentes (je n'ai pas d'images en mode local), tout en gardant l'idée du meilleur score persistant 


