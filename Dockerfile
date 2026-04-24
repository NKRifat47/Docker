FROM ubuntu:24.04

RUN apt update 

RUN apt install golang -y

RUN apt install curl -y 

WORKDIR /app

COPY ./server.go ./server.go

CMD [ "go", "run", "server.go" ]
