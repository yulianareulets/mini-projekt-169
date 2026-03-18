FROM nginx:alpine

# Leeres Verzeichnis vorbereiten (damit Volume sauber gemountet wird)
RUN rm -rf /usr/share/nginx/html/* && \
    mkdir -p /var/log/nginx && \
    chown -R nginx:nginx /var/log/nginx

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
