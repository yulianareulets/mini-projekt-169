FROM nginx:alpine

# Replace the default NGINX page with our own website
RUN rm -rf /usr/share/nginx/html/*
COPY website/ /usr/share/nginx/html/

EXPOSE 80

# Docker regularly checks that the website responds
HEALTHCHECK --interval=30s --timeout=3s CMD wget -q --spider http://127.0.0.1/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
