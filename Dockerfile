FROM nginx:stable
RUN apt update
RUN apt -y install iputils-ping curl
RUN rm -f /etc/nginx/conf.d/default.conf
RUN printf '\nstream {\n    upstream wordpress {\n        server webserver:80;\n    }\n    server {\n        listen 8080;\n        proxy_pass wordpress;\n    }\n}\n' >> /etc/nginx/nginx.conf
EXPOSE 8080
