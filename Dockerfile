FROM alpine:latest

COPY ./app

CMD ["echo","/app/hola"]
