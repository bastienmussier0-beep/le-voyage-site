# Site de téléchargement du Voyage d'Ebrar, servi par nginx sur Coolify.
# L'APK ne vit pas dans l'image : il se dépose dans le volume /apk (voir nginx.conf).
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/
COPY media/ /usr/share/nginx/html/media/
EXPOSE 80
