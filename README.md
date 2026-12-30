# DevSecOps TaskManager

### Développement d'une API REST, automatisation CI/CD et intégration des pratiques DevSecOps

![Java](https://img.shields.io/badge/Java-21-orange)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-3.5.7-brightgreen)
![MySQL](https://img.shields.io/badge/MySQL-Database-blue)
![Jenkins](https://img.shields.io/badge/Jenkins-CI%2FCD-red)
![Docker](https://img.shields.io/badge/Docker-Containers-blue)
![DevSecOps](https://img.shields.io/badge/DevSecOps-Security-green)

---

## 1. Présentation du projet

**DevSecOps TaskManager** est un projet de développement d'une application de gestion de tâches basé sur Java et Spring Boot, associé à une démarche DevSecOps.

Le projet consiste à développer une API REST permettant de gérer des tâches et à mettre en place une chaîne d'intégration continue (CI/CD) avec Jenkins.

Il intègre également plusieurs outils dédiés à l'analyse de la qualité du code, à la détection des vulnérabilités, à la conteneurisation et à la publication des images Docker.

L'objectif est de découvrir et de mettre en pratique les différentes étapes du cycle de vie d'une application selon les principes DevSecOps.

## 2. Objectifs du projet

- Développer une API REST avec Spring Boot.
- Implémenter les opérations CRUD.
- Assurer la persistance des données avec MySQL.
- Organiser le code selon une architecture en couches.
- Automatiser la compilation et les tests avec Jenkins.
- Analyser la qualité du code avec SonarQube.
- Vérifier les dépendances avec OWASP Dependency-Check.
- Analyser les images Docker avec Trivy.
- Construire et publier des images Docker automatiquement.
- Mettre en pratique les principes de sécurité tout au long du pipeline.
- Explorer la conteneurisation et l'orchestration avec Docker et Kubernetes.

## 3. Technologies et outils utilisés

| Catégorie | Technologies |
|---|---|
| Langage | Java 21 |
| Framework | Spring Boot 3.5.7 |
| Développement API | Spring Web, REST |
| Persistance | Spring Data JPA, Hibernate |
| Base de données | MySQL |
| Validation | Jakarta Validation |
| Tests | JUnit, Mockito, H2 |
| Build | Maven |
| CI/CD | Jenkins |
| Qualité du code | SonarQube |
| Sécurité des dépendances | OWASP Dependency-Check |
| Sécurité des conteneurs | Trivy |
| Conteneurisation | Docker |
| Publication des images | Docker Hub |
| Orchestration | Kubernetes, Minikube |
| Gestion du code source | Git, GitHub |

## 4. Architecture globale

Le projet repose sur deux parties complémentaires : l'application de gestion des tâches et le pipeline DevSecOps.

### Architecture de l'application

```text
              Client HTTP / Postman
                       |
                       v
                  TaskController
                       |
                       v
                   TaskService
                       |
                       v
                 TaskRepository
                       |
                       v
                     MySQL
```

### Architecture du pipeline DevSecOps

```text
                    GitHub
                       |
                       v
                    Jenkins
                       |
                       v
                  Maven Build
                       |
                       v
                 Tests automatisés
                       |
                       v
                   SonarQube
                       |
                       v
              OWASP Dependency-Check
                       |
                       v
                  Docker Build
                       |
                       v
                   Trivy Scan
                       |
                       v
                  Docker Hub
```

Cette organisation permet d'automatiser plusieurs étapes du développement et de renforcer progressivement les contrôles de qualité et de sécurité.

## 5. Développement de l'application Spring Boot

L'application est développée avec Java 21 et Spring Boot 3.5.7.

Elle expose une API REST permettant de gérer les tâches à travers les opérations CRUD.

### 5.1 Architecture en couches

Le code est organisé en plusieurs couches afin de séparer les responsabilités.

**Controller – TaskController**

Le contrôleur reçoit les requêtes HTTP et expose les endpoints de l'API sous `/api/tasks`.

Il transmet les opérations à la couche Service.

**Service – TaskService**

Cette couche contient la logique métier de l'application :

- Création d'une tâche.
- Récupération de toutes les tâches.
- Recherche d'une tâche par son identifiant.
- Modification d'une tâche.
- Suppression d'une tâche.

Lors de la création ou de la modification, le titre est nettoyé avec `trim()`. Si aucun statut n'est fourni, le statut `TODO` est attribué par défaut.

**Repository – TaskRepository**

Cette couche assure l'accès à la base de données avec Spring Data JPA.

**Entity – Task**

L'entité représente les tâches enregistrées dans la base de données.

**DTO – TaskRequest**

Cette classe permet de recevoir les données envoyées par les clients lors de la création ou de la modification.

**Gestion des exceptions**

Le projet utilise `ResourceNotFoundException` et `GlobalExceptionHandler` pour gérer les erreurs liées aux ressources inexistantes et centraliser le traitement des exceptions.

### 5.2 Gestion des statuts

Chaque tâche possède un statut défini par l'énumération `TaskStatus` :

| Statut | Signification |
|---|---|
| TODO | Tâche à faire |
| IN_PROGRESS | Tâche en cours |
| DONE | Tâche terminée |

## 6. API REST et opérations CRUD

L'application expose les endpoints suivants :

**URL de base :**

`http://localhost:8081/api/tasks`

| Méthode HTTP | Endpoint | Fonction |
|---|---|---|
| GET | `/api/tasks` | Récupérer toutes les tâches |
| GET | `/api/tasks/{id}` | Récupérer une tâche par ID |
| POST | `/api/tasks` | Ajouter une nouvelle tâche |
| PUT | `/api/tasks/{id}` | Modifier une tâche |
| DELETE | `/api/tasks/{id}` | Supprimer une tâche |

### Exemple de création d'une tâche

Requête :

`POST /api/tasks`

```json
{
  "title": "Préparer le pipeline CI/CD",
  "description": "Configurer Jenkins et automatiser les tests",
  "status": "TODO"
}
```

La validation des données est déclenchée avec `@Valid`.

Le statut est facultatif : lorsqu'il n'est pas fourni, la valeur `TODO` est utilisée automatiquement.

### Exemple de modification

Requête :

`PUT /api/tasks/1`

```json
{
  "title": "Finaliser le pipeline CI/CD",
  "description": "Vérifier les étapes du pipeline",
  "status": "IN_PROGRESS"
}
```

### Codes de réponse HTTP

| Opération | Code HTTP |
|---|---|
| Lecture réussie | 200 OK |
| Création réussie | 201 Created |
| Suppression réussie | 204 No Content |

## 7. Intégration de la base de données MySQL

MySQL est utilisé pour stocker les tâches et assurer la persistance des données.

L'intégration est réalisée avec Spring Data JPA et Hibernate.

Les principaux paramètres sont :

- Nom de la base : `taskmanager_db`.
- Port de l'application : `8081`.
- Driver JDBC : `com.mysql.cj.jdbc.Driver`.

La configuration se trouve dans `application.properties`.

Les variables d'environnement suivantes permettent de personnaliser la connexion :

```text
DB_URL
DB_USERNAME
DB_PASSWORD
```

Configuration Hibernate :

```properties
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.open-in-view=false
```

Hibernate assure la gestion de la correspondance entre les objets Java et les tables de la base de données.

## 8. Tests automatisés

Le projet intègre des tests automatisés avec :

- **JUnit** : exécution des tests.
- **Mockito** : simulation des dépendances.
- **H2** : base de données utilisée dans l'environnement de test.

Ces tests permettent de vérifier le comportement de l'application et de ses services.

**Résultat obtenu dans Jenkins : 7 tests réussis sur 7.**

Commande d'exécution :

```bash
./mvnw clean test
```

## 9. Automatisation CI/CD avec Jenkins

Jenkins est utilisé pour automatiser les différentes étapes du cycle de développement.

Le pipeline est défini dans le fichier `Jenkinsfile`.

### Étapes du pipeline

| Étape | Outil | Description |
|---|---|---|
| Checkout | Git | Récupération du code source |
| Maven Build | Maven | Compilation de l'application |
| Test | JUnit / Mockito | Exécution des tests automatisés |
| SonarQube Analysis | SonarQube | Analyse de la qualité du code |
| Dependency Check | OWASP | Analyse des dépendances |
| Docker Build | Docker | Construction de l'image |
| Trivy Scan | Trivy | Analyse de sécurité de l'image |
| Docker Hub Push | Docker Hub | Publication de l'image |

### Fonctionnement

Lorsqu'un build est lancé, Jenkins récupère le code source depuis GitHub, compile le projet avec Maven et exécute les tests.

Le pipeline poursuit ensuite avec les analyses de qualité et de sécurité, construit l'image Docker, effectue son analyse avec Trivy et publie l'image sur Docker Hub.

### Résultat obtenu

Le **Build 23** a été exécuté avec succès.

Les étapes principales du pipeline ont abouti à la publication de l'image Docker.

## 10. Analyse de la qualité du code avec SonarQube

SonarQube est intégré au pipeline Jenkins pour effectuer une analyse statique du code source.

Il permet notamment de :

- Identifier les problèmes potentiels dans le code.
- Détecter certaines mauvaises pratiques.
- Améliorer la maintenabilité.
- Suivre différents indicateurs de qualité.

L'analyse SonarQube a été exécutée avec succès dans le pipeline.

## 11. Analyse des dépendances avec OWASP Dependency-Check

OWASP Dependency-Check est utilisé pour analyser les bibliothèques et dépendances du projet.

L'objectif est d'identifier les dépendances associées à des vulnérabilités connues.

Le plugin Maven utilisé est :

`dependency-check-maven:12.2.2`

La configuration du plugin comprend un seuil de sévérité CVSS de 7 pour le contrôle du build.

### Résultats de l'analyse

| Indicateur | Résultat |
|---|---:|
| Dépendances analysées | 67 |
| Dépendances uniques | 39 |
| Dépendances vulnérables | 0 |
| Vulnérabilités détectées | 0 |

Le rapport HTML généré est archivé dans :

`reports/security/dependency-check-report.html`

## 12. Analyse de sécurité des images Docker avec Trivy

Trivy est intégré au pipeline Jenkins pour analyser l'image Docker et rechercher des vulnérabilités.

La configuration mise en place utilise les niveaux de sévérité HIGH et CRITICAL et analyse les paquets du système d'exploitation.

### Résultat enregistré

| Indicateur | Résultat |
|---|---|
| Image analysée | `taskmanager:1.0` |
| Système détecté | Ubuntu 26.04 |
| Vulnérabilités détectées | 0 |

Le rapport généré est disponible dans :

`reports/security/trivy-report.txt`

Cette intégration permet d'ajouter un contrôle de sécurité des conteneurs au processus CI/CD. L'amélioration de l'analyse et l'actualisation régulière de sa base de vulnérabilités font également partie de la démarche de sécurisation.

## 13. Conteneurisation avec Docker

Docker est utilisé pour construire une image de l'application et faciliter son exécution dans un environnement conteneurisé.

Les fichiers principaux sont :

- `Dockerfile` : décrit les étapes de construction de l'image.
- `.dockerignore` : définit les fichiers à exclure du contexte de construction.
- `docker-compose.yml` : contient la configuration préparée pour l'application et MySQL.

### Construction de l'image

```bash
docker build -t taskmanager:1.0 .
```

La construction de l'image Docker est également intégrée au pipeline Jenkins.

### Configuration Docker Compose

Un travail de configuration a été réalisé avec Docker Compose afin d'organiser les services de l'application et de la base de données.

La configuration a fait l'objet d'une vérification syntaxique.

Commande de lancement prévue :

```bash
docker compose up --build
```

## 14. Publication de l'image sur Docker Hub

Docker Hub est utilisé pour héberger et partager l'image Docker générée par Jenkins.

**Dépôt Docker Hub :**

https://hub.docker.com/r/eyacharfi/taskmanager

Les tags publiés comprennent :

- `latest`
- `build-23`

La publication automatique de l'image a été réalisée avec succès lors du Build 23.

Pour récupérer l'image :

```bash
docker pull eyacharfi/taskmanager:latest
```

## 15. Initiation à l'orchestration avec Kubernetes

Une première étape de préparation à l'orchestration a été réalisée avec Kubernetes.

Le travail consiste à organiser les ressources nécessaires au fonctionnement de l'application et de MySQL à travers des fichiers de configuration YAML.

Les fichiers créés sont :

| Fichier | Fonction |
|---|---|
| `deployment.yaml` | Configuration du déploiement de l'application |
| `mysql-deployment.yaml` | Configuration du déploiement MySQL |
| `mysql-pvc.yaml` | Configuration du stockage persistant |
| `mysql-service.yaml` | Exposition du service MySQL |
| `taskmanager-service.yaml` | Exposition du service TaskManager |

La syntaxe des fichiers YAML a été vérifiée avec PyYAML.

Ce travail constitue une première étape dans la découverte de l'orchestration des conteneurs et sera progressivement enrichi pour approfondir la maîtrise de Kubernetes et Minikube.

## 16. Rapports de sécurité

Les rapports générés pendant les analyses sont conservés dans le dépôt GitHub afin de faciliter leur consultation.

```text
reports/
└── security/
    ├── README.md
    ├── dependency-check-report.html
    └── trivy-report.txt
```

Ils permettent de conserver une trace des contrôles réalisés et de suivre les résultats des analyses de sécurité.

## 17. Structure du projet

```text
DevSecOps-TaskManager/
│
├── .mvn/
│
├── k8s/
│   ├── deployment.yaml
│   ├── mysql-deployment.yaml
│   ├── mysql-pvc.yaml
│   ├── mysql-service.yaml
│   └── taskmanager-service.yaml
│
├── reports/
│   └── security/
│       ├── README.md
│       ├── dependency-check-report.html
│       └── trivy-report.txt
│
├── src/
│   ├── main/
│   │   ├── java/com/devsecops/taskmanager/
│   │   │   ├── controller/
│   │   │   ├── dto/
│   │   │   ├── entity/
│   │   │   ├── exception/
│   │   │   ├── repository/
│   │   │   ├── service/
│   │   │   └── TaskmanagerApplication.java
│   │   │
│   │   └── resources/
│   │       └── application.properties
│   │
│   └── test/
│       ├── java/com/devsecops/taskmanager/
│       └── resources/
│           └── application.properties
│
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── Jenkinsfile
├── mvnw
├── mvnw.cmd
├── pom.xml
├── PROJECT_STATUS.md
└── README.md
```

## 18. Installation et utilisation

### Prérequis

- Java 21.
- Git.
- Maven Wrapper inclus dans le projet.
- MySQL pour l'exécution locale.
- Docker pour la construction des images.

### 18.1 Cloner le dépôt

```bash
git clone https://github.com/eya940/DevSecOps-TaskManager.git
```

```bash
cd DevSecOps-TaskManager
```

### 18.2 Compiler et exécuter les tests

```bash
./mvnw clean test
```

### 18.3 Générer le fichier JAR

```bash
./mvnw clean package
```

### 18.4 Configurer la connexion MySQL

Exemple de configuration des variables d'environnement :

```bash
export DB_URL="jdbc:mysql://localhost:3306/taskmanager_db?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
export DB_USERNAME="root"
export DB_PASSWORD="YOUR_PASSWORD"
```

### 18.5 Lancer l'application

```bash
./mvnw spring-boot:run
```

L'application utilise le port `8081`.

L'API est accessible à :

`http://localhost:8081/api/tasks`

### 18.6 Construire l'image Docker

```bash
docker build -t taskmanager:1.0 .
```

## 19. Amélioration continue

Le projet s'inscrit dans une démarche d'apprentissage et d'amélioration continue des pratiques DevSecOps.

Les travaux de développement et d'expérimentation permettent notamment d'approfondir :

- L'automatisation du pipeline CI/CD.
- Le renforcement des contrôles de sécurité.
- L'amélioration de la conteneurisation.
- La configuration et l'orchestration avec Kubernetes.
- La gestion des configurations et des secrets.
- La surveillance et la qualité des applications.

## 20. Auteur et liens du projet

**Auteur :** Eya Charfi

**Projet :** DevSecOps TaskManager

**Dépôt GitHub :**

https://github.com/eya940/DevSecOps-TaskManager

**Docker Hub :**

https://hub.docker.com/r/eyacharfi/taskmanager

---

*DevSecOps TaskManager est un projet pratique visant à appliquer les principes DevSecOps à travers le développement d'une API REST, l'intégration continue, les tests automatisés, l'analyse de sécurité et la conteneurisation.*
