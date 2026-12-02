# Compte rendu TP3 : intégration continue avec GitHub

**Matière :** Plateforme collaborative et intégration continue (DevOps)<br>
**Établissement :** Institut Supérieur d'Informatique et de Multimédia de Sfax (ISIMS)<br>
**Année universitaire :** 2026–2027<br>
**Enseignante :** Siwar CHAABENE<br>
**Étudiant(e) :** _À compléter_<br>
**Classe / groupe :** _À compléter_<br>
**Date de rédaction :** 2 décembre 2026

## Objectif

Dans ce TP, nous avons repris l'application FastAPI du TP2. Nous avons ajouté la soustraction, écrit des tests et automatisé les vérifications avec GitHub Actions. Nous avons utilisé GitHub à la place de GitLab.

**Dépôt GitHub :** [medjmalami/TP-3-devops](https://github.com/medjmalami/TP-3-devops)

## Environnement et vérifications locales

- Python 3.11 et FastAPI
- `uv`, `pytest`, `pytest-cov` et Pylint
- GitHub Actions pour lancer les vérifications après un push ou une Pull Request

En local, nous avons installé les dépendances avec `uv sync --locked --dev`, lancé les tests avec `uv run pytest -v`, calculé la couverture avec `uv run pytest -v --cov=main --cov-report=term-missing` et vérifié le code avec `uv run pylint main.py test_main.py`.

## 1. Vérification de l'application existante

Avant d'ajouter la nouvelle fonctionnalité, nous avons vérifié les routes déjà présentes : accueil, addition, message, multiplication, division et gestion des éléments. Les tests couvrent aussi la division par zéro et la suppression d'un élément inexistant.

## 2. Nouvelle fonctionnalité : soustraction

La route `GET /soustraction` reçoit deux entiers `a` et `b` dans l'URL et renvoie leur différence. Par exemple, avec `a=5` et `b=3`, le résultat est `2`.

Nous avons ajouté le test dans `test_main.py` avec le `TestClient` de FastAPI. Il vérifie le code HTTP et la réponse JSON.

## 3. Tests automatisés et rapport JUnit

Dans `.github/workflows/ci.yml`, le job `run-test` lance `pytest -v` et conserve le rapport JUnit XML comme artefact `junit-test-report`.

## 4–5. Couverture du code

Nous avons ajouté des tests pour les autres routes et leurs cas d'erreur. À la fin, les **7 tests passent**. Pour `main.py`, pytest-cov compte **51 instructions et aucune instruction manquée : la couverture est de 100 %**, au-dessus de l'objectif de 90 %.

Les tests couvrent notamment les réponses d'erreur pour la division par zéro et un élément absent, ainsi que le retour `127.0.0.1` quand la recherche d'adresse IP échoue. La couverture montre quelles lignes ont été exécutées; elle ne remplace pas la vérification des résultats attendus.

Le job `calculate-coverage` affiche le résultat dans le résumé GitHub et publie les rapports XML et HTML comme artefact `coverage-report`.

## 6. Qualité du code avec Pylint

Au premier scan, Pylint a signalé des docstrings manquantes et un import inutilisé. Nous avons corrigé ces points. Le résultat final est **10,00/10** pour `main.py` et `test_main.py`. Le job `pylint` fait le même contrôle dans GitHub Actions.

## 7. Pull Request et résultat du pipeline

Nous avons travaillé sur `feature/soustraction-with-unit-tests`, puis ouvert la [Pull Request #1](https://github.com/medjmalami/TP-3-devops/pull/1) vers `main`. Elle a été fusionnée le **27 novembre 2026** (commit `d5fae75`).

Après la fusion, le [pipeline sur `main`](https://github.com/medjmalami/TP-3-devops/actions/runs/45985388735) a réussi. Les trois jobs (`pylint`, `run-test` et `calculate-coverage`) sont passés. Le run contient les rapports JUnit et coverage en artefacts.

GitHub Actions n'utilise pas de *stages* comme GitLab CI. Dans notre workflow, `run-test` et `calculate-coverage` attendent la fin de `pylint`, puis peuvent tourner en parallèle.

## Captures d'écran

Les trois premières captures montrent les vérifications faites en local. Les deux dernières montrent les résultats GitHub Actions et la Pull Request.

![Tests locaux](<2026-12-02-221753_hyprshot.png>)

![Couverture locale](<2026-12-02-221820_hyprshot.png>)

![Pylint et couverture](<2026-12-02-221842_hyprshot.png>)

![Pipeline GitHub Actions](<Screenshot 2026-12-02 at 22-22-54 Complete GitHub CI quality and coverage pipeline · medjmalami_TP-3-devops@03bf911.png>)

![Pull Request fusionnée](<Screenshot 2026-12-02 at 22-21-57 Feature_soustraction with unit tests by medjmalami · Pull Request #1 · medjmalami_TP-3-devops.png>)

## Validation des acquis

1. **Pourquoi écrire des tests unitaires ?** Ils nous permettent de vérifier rapidement qu'une partie du programme renvoie le résultat attendu, et de repérer une régression après une modification.
2. **À quoi sert la couverture ?** Elle nous indique quelles lignes les tests ont exécutées et nous aide à trouver les parties qui ne sont pas testées. Le pourcentage seul ne dit pas si les assertions sont suffisantes.
3. **Faut-il un dépôt par développeur ?** Pour ce TP, un dépôt partagé avec une branche par fonctionnalité et des Pull Requests est plus simple. Les forks sont utiles quand une personne extérieure n'a pas accès au dépôt principal.
4. **Quand fusionner dans `main` ?** Nous gardons le travail en cours sur une branche, puis nous fusionnons quand la Pull Request est relue et que les contrôles passent. Il vaut mieux intégrer de petites modifications régulièrement.

## Conclusion

Nous avons ajouté et testé la soustraction, puis automatisé Pylint, les tests et la couverture dans GitHub Actions. Les 7 tests passent, la couverture de `main.py` est de 100 % et Pylint donne 10/10. La Pull Request a été fusionnée et le pipeline sur `main` a réussi.
