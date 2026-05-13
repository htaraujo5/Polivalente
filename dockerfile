FROM nginx:1.27-alpine

RUN rm -rf /usr/share/nginx/html/* \
    && rm -f /etc/nginx/conf.d/default.conf

COPY nginx/site.conf /etc/nginx/conf.d/default.conf

COPY index.html /usr/share/nginx/html/
COPY robots.txt /usr/share/nginx/html/
COPY img/ /usr/share/nginx/html/img/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]