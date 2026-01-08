# Java, Spring Boot Mini Projet - Système de Gestion de Bibliothèque

## Lien du projet GitHub
[Repository GitHub](https://github.com/1-thegreenprogrammer/Syst-me-de-Gestion-de-Biblioth-que)

## Identifiants
- **Connexion Admin** :
    - Email : `admin@admin.in`
    - Mot de passe : `Gema123`
- **Connexion Étudiant** :
    - Email : `etudiant@gema.edu`
    - Mot de passe : `Gema123`

## Aperçu de l'Application
Cette application est un **Système de Gestion de Bibliothèque** avec deux rôles utilisateurs :
- **Étudiant** : Peut parcourir les livres disponibles dans la bibliothèque.
- **Admin** : Gère les livres, les auteurs, les catégories et les éditeurs.

## URL de l'Application
- L'application fonctionne sur : `http://127.0.0.1:8080`

## Options de Déploiement

### 🐳 Option 1 : Docker Compose (Recommandé pour le développement)

#### Prérequis
- **Docker** et **Docker Compose** installés

#### Déploiement Local
```bash
# Construire et démarrer tous les services
docker-compose up --build

# Arrêter les services
docker-compose down
```

L'application sera accessible à : `http://localhost:8080`

#### Déploiement avec Docker Hub
```bash
# 1. Construire et pousser l'image vers Docker Hub
./build-and-push.sh votre-dockerhub-username

# 2. Mettre à jour docker-compose-hub.yml avec votre username
# 3. Démarrer avec l'image de Docker Hub
docker-compose -f docker-compose-hub.yml up
```

### ☸️ Option 2 : Kubernetes (Production)

#### Prérequis
- **Kubernetes cluster** (Minikube, Docker Desktop K8s, ou cloud provider)
- **kubectl** configuré
- **Docker Hub account**

#### Déploiement
```bash
# 1. Construire et pousser vers Docker Hub
./build-and-push.sh votre-dockerhub-username

# 2. Déployer sur Kubernetes
./k8s/k8s-deploy.sh votre-dockerhub-username

# 3. Accéder à l'application
kubectl port-forward svc/library-management-service 8080:80 -n library-management
```

#### Nettoyage Kubernetes
```bash
./k8s/k8s-cleanup.sh
```

### 💻 Option 3 : Installation Locale (Traditionnel)

#### Remarque
L'application utilise une base de données MySQL dans un conteneur avec les identifiants mentionnés ci-dessous. Vous devez configurer le conteneur MySQL localement pour y accéder.

#### Configuration de la base de données MySQL dans un conteneur
Exécutez la commande suivante pour créer un conteneur MySQL avec les bonnes configurations :
```sh
docker run --name mysql-library -e MYSQL_ROOT_PASSWORD=rootpassword -e MYSQL_DATABASE=library_db -p 3306:3306 -d mysql:8.0
```

Assurez-vous que le conteneur est en cours d'exécution avant de démarrer l'application.

#### Étape 1 : Cloner le Dépôt
Téléchargez ou clonez le code source depuis GitHub vers votre machine locale.

#### Étape 2 : Installer les Prérequis
- Installer **JDK 17** : [Télécharger JDK 17](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html)
- Installer **Maven** : [Télécharger Maven](https://maven.apache.org/install.html)
- Installer un IDE (Optionnel) : IntelliJ IDEA, Eclipse ou Apache NetBeans

#### Étape 3 : Compiler et Exécuter l'Application
```sh
mvn clean install
mvn spring-boot:run
```

#### Étape 4 : Accéder à l'Application
Ouvrez votre navigateur et visitez :
```
http://127.0.0.1:8080
```

## Pile Technologique
- **Java 17**
- **Spring Boot**
- **Maven**
- **MySQL** (Base de données)
- **Docker** & **Docker Compose** (Conteneurisation)
- **Kubernetes** (Orchestration - Optionnel)
- **Thymeleaf** (Moteur de templates)

## Structure du Projet
```
├── Dockerfile                    # Configuration Docker pour l'application
├── docker-compose.yml           # Services Docker pour développement
├── docker-compose-hub.yml       # Services Docker avec image Docker Hub
├── build-and-push.sh            # Script pour construire et pousser vers Docker Hub
├── k8s/                         # Manifests Kubernetes
│   ├── namespace.yaml
│   ├── mysql-deployment.yaml
│   ├── mysql-service.yaml
│   ├── mysql-pvc.yaml
│   ├── app-deployment.yaml
│   ├── app-service.yaml
│   ├── app-configmap.yaml
│   ├── ingress.yaml
│   ├── k8s-deploy.sh
│   ├── k8s-cleanup.sh
│   └── README.md
├── src/                         # Code source Java
├── pom.xml                      # Configuration Maven
└── README.md                    # Ce fichier
```

## Configuration de l'Application

### Configuration Locale
Fichier : `src/main/resources/application.properties`
```properties
server.port=8080
server.error.whitelabel.enabled=false

# Configuration de la connexion
spring.datasource.url=jdbc:mysql://localhost:3306/library_db
spring.datasource.username=root
spring.datasource.password=rootpassword

# Configuration JPA
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

# Logging
logging.level.org.hibernate.SQL=DEBUG
logging.level.org.hibernate.type.descriptor.sql.BasicBinder=TRACE
```

### Configuration Docker
Fichier : `src/main/resources/application-docker.properties`
```properties
spring.datasource.url=jdbc:mysql://mysql:3306/library_db
spring.datasource.username=libraryuser
spring.datasource.password=librarypass
spring.jpa.hibernate.ddl-auto=update
```

### Configuration Kubernetes
La configuration est gérée via ConfigMap dans `k8s/app-configmap.yaml`

## Base de Données

### Identifiants par défaut
- **Root** : `root` / `rootpassword`
- **Application** : `libraryuser` / `librarypass`
- **Database** : `library_db`

### Environnements
- **Local** : MySQL sur `localhost:3306`
- **Docker** : MySQL sur `mysql:3306` (service Docker)
- **Kubernetes** : MySQL sur `mysql-service:3306` (service K8s)

## Captures d'écran

### Page de Connexion
![Page de Connexion](untitled/capture/page de connection.png)

### Interface de l'Application d'Admin
![Interface de l'Application](untitled/capture/page de admistarteur.png)

### Interface de l'Application d'un Utilisateur Normal
![Interface de l'Application](untitled/capture/page de l utlisateur.png)

## Dépannage

### Problèmes Communs

#### Docker
```bash
# Vérifier les logs des conteneurs
docker-compose logs app
docker-compose logs mysql

# Reconstruire les images
docker-compose build --no-cache

# Nettoyer complètement
docker-compose down -v
docker system prune -f
```

#### Kubernetes
```bash
# Vérifier les pods
kubectl get pods -n library-management

# Logs des pods
kubectl logs -f deployment/library-management-app -n library-management
kubectl logs -f deployment/mysql -n library-management

# Décrire les problèmes
kubectl describe pod <pod-name> -n library-management
```

### Port par Défaut
- **Application** : `8080`
- **MySQL** : `3306`

### Support
Pour toute question ou problème, veuillez consulter la documentation détaillée dans le dossier `k8s/README.md` ou créer une issue sur le repository GitHub.

---

## 📄 Licence
Ce projet est conçu pour gérer efficacement les opérations de la bibliothèque, offrant une interface simple et intuitive pour les administrateurs et les étudiants.
