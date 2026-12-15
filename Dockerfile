FROM busybox:1.37.0

WORKDIR /www

RUN printf '%s\n' '<!doctype html>' '<html><body>hola mundo ms-hola</body></html>' > index.html \
    && printf 'ok\n' > livez

EXPOSE 8002

CMD ["httpd", "-f", "-p", "8002", "-h", "/www"]
