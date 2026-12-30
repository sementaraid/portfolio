FROM nginxinc/nginx-unprivileged:stable-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf

# Only these paths are public. List new public files here explicitly.
COPY index.html 404.html robots.txt /usr/share/nginx/html/
COPY work/ /usr/share/nginx/html/work/
