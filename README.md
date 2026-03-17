# 🐳 Projet : Welcome to Docker - Part 1

**Auteur :** MICHEL Flavie  
**Formation :** La Plateforme  
**Objectif :** Découverte des commandes de base de Docker et manipulation de conteneurs.

---

## 🛠️ 1. Vérification de l'installation

Pour s'assurer que Docker est bien installé et fonctionnel, voici la version actuelle :

> **Correction de l'erreur du support :** Le document propose `docker-version`. La commande professionnelle correcte exige un espace et des tirets.

`ash
docker --version
`

**Explication :** Cette commande retourne la version exacte du client et du daemon Docker installés sur la machine.

---

## 🔍 2. Les Commandes de base

Exploration de l'environnement Docker via le terminal.

**Informations globales :**
`ash
docker info
`

**Lister les conteneurs actifs :**
`ash
docker ps
`

**Lister les images locales :**
`ash
docker images
`

---

## 🚀 3. Pull et Run du conteneur "Welcome to Docker"

**Récupération de l'image :**

Téléchargement de l'image officielle demandée pour le Job 01.
`ash
docker pull docker/welcome-to-docker
`

**Lancement du conteneur :**

> **Correction de l'erreur du support :** La syntaxe `--rm-p` est incorrecte. Il faut un espace entre l'argument de suppression automatique et l'argument de port.

`ash
docker run -it --rm -p 8080:80 docker/welcome-to-docker
`

**Explication :** L'option `-p 8080:80` mappe le port 8080 de l'hôte vers le port 80 du conteneur. L'option `--rm` détruira le conteneur automatiquement à son arrêt.

**Accès au conteneur via le navigateur :**
Accès réussi via l'URL [http://localhost:8080](http://localhost:8080).

---

## 🧹 4. Commandes d'arrêt et de nettoyage

**Arrêter le conteneur :**
`ash
docker stop <ID_DU_CONTENEUR>
`
*(Note : Comme nous avons utilisé l'option `--rm`, le conteneur se supprime automatiquement après l'arrêt).*

---

## 📚 5. Anti-sèche des commandes de suppression

Voici la liste des commandes pour purger l'environnement Docker :

- **Un conteneur spécifique :** `docker rm <ID_CONTENEUR>`
- **Plusieurs conteneurs :** `docker rm <ID_1> <ID_2>`
- **Tous les conteneurs arrêtés :** `docker container prune`
- **Forcer la suppression d'un conteneur actif :** `docker rm -f <ID_CONTENEUR>`

- **Une image spécifique :** `docker rmi <ID_IMAGE>`
- **Plusieurs images :** `docker rmi <ID_1> <ID_2>`
- **Toutes les images inutilisées (dangling) :** `docker image prune`
- **Toutes les images non utilisées par un conteneur :** `docker image prune -a`
- **Forcer la suppression d'une image :** `docker rmi -f <ID_IMAGE>`

---

## 🖼️ Captures d'écran (Preuves des manipulations)

**Version de Docker :**  
![Docker Version](images/docker-version.png)

**Lancement avec -it :**  
![Docker Run It](images/docker-run-it.png)

**Lancement du serveur web sur le port 8080 :**  
![Docker Run Web](images/docker-run--d-p-808080%20mon-image-web.png)

**Vérification du port 8080 :**  
![Port 8080](images/port8080.png)

**Vérification IPv4 :**  
![IPv4 adresse](images/ipv4.png)

**Rendu Texte HTML :**  
![Texte HTML](images/texte-html.png)

**Rendu Image (Mario) :**  
![Image Mario](images/image-mario.png)
