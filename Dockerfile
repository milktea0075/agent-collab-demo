# 把 app/ 的靜態網站包成映像檔，容器在 8080 提供 HTTP 服務
FROM nginxinc/nginx-unprivileged:alpine
COPY app/ /usr/share/nginx/html/
EXPOSE 8080
