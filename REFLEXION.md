# Réflexion

## TP2 : Git et GitHub

1. **Quel est le meilleur des 3 modèles ? Peut-on le prouver ?**
   Avec Git, on garde les trois versions du code et leurs messages, mais pas
   les résultats chiffrés. Git seul ne prouve donc pas quel modèle est le
   meilleur. Il faut mesurer et enregistrer les métriques (voir TP3).

2. **Peut-on redonner exactement le modèle de l'Essai 1 ?**
   Oui pour le code : `git checkout <commit> -- churn_model.ipynb` restaure le
   notebook tel qu'il était. Le fichier model.pkl, lui, n'est pas dans Git
   (il est dans le .gitignore).

3. **Un camarade peut-il reproduire notre travail sur une autre machine ?**
   En partie : avec `git clone` il récupère le code et les données, mais il
   doit recréer son environnement virtuel et réentraîner le modèle.

Remarque : j'ai fait les essais 2 et 3 dans le notebook, sans un commit
séparé pour chacun.

## TP3 : MLflow

1. **Quel est le meilleur modèle ?**
   En triant les runs par f1, essai-1 et essai-3 sont à égalité (f1 = 0,889).
   Je choisis essai-3, plus simple car il n'utilise pas la colonne salaire.
   L'essai 2 a une accuracy de 0,96 mais un f1 de 0,333 : l'accuracy seule
   cache le fait qu'il rate presque tous les clients qui partent.

2. **Peut-on redonner exactement le modèle d'un essai ?**
   Oui, avec `mlflow.sklearn.load_model("runs:/<id>/model")`. Chaque run
   garde son propre modèle, rien n'est écrasé.

3. **Un camarade peut-il reproduire notre travail ?**
   Presque : les paramètres et les versions des bibliothèques sont
   enregistrés dans chaque run, mais il manque encore un environnement
   identique partout (ce que Docker apportera).

## TP4 : Registry et API

1. **Comment désigner officiellement le modèle à utiliser ?**
   Avec l'alias `champion` dans le Registry :
   `models:/churn-model@champion` pointe vers la version choisie, et on peut
   le déplacer en une ligne sans changer le code.

2. **Comment une application peut-elle utiliser le modèle ?**
   Par une requête web à l'API FastAPI : `POST /predict` avec un JSON, et la
   réponse contient la prédiction. Les données invalides sont refusées (422).

3. **Que se passe-t-il quand on change de champion ?**
   On déplace l'alias vers une autre version et on redémarre l'API. Le code
   de l'API et des applications clientes ne change pas.

## TP5 : Docker et Compose
- Le conteneur contient le code et le modèle : même résultat partout.
- Docker Compose lance MLflow et l'API avec une seule commande.
- Le volume conserve le Registry quand les conteneurs sont supprimés.

## TP6 : CI/CD
- Le pipeline entraîne le modèle, lance les tests, puis construit l'image.
- Un test cassé arrête le pipeline : l'image n'est pas construite (needs: tests).
- La publication sur GHCR n'a lieu que sur la branche develop.