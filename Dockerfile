# Utilisation d'une image de base allégée (Alpine) pour optimiser les performances et la sécurité
FROM nginx:alpine

# Ajout des métadonnées pour la traçabilité
LABEL maintainer="Ton Nom <ton.email@exemple.com>"
LABEL description="Serveur web statique pour le rendu La Plateforme"

# Copie de ton fichier HTML local vers le répertoire du serveur Nginx dans le conteneur
COPY ./index.html /usr/share/nginx/html/index.html

# Documentation du port réseau utilisé par l'application
EXPOSE 80

# Commande de lancement du processus principal
CMD ["nginx", "-g", "daemon off;"] 