FROM nginx:1.27-alpine

RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY index.html /usr/share/nginx/html/
COPY assets     /usr/share/nginx/html/assets
COPY uploads    /usr/share/nginx/html/uploads

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
