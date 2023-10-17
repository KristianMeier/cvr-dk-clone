FROM golang:1.17

WORKDIR /app

COPY . .

RUN go mod download

RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o main .

EXPOSE 4004

CMD ["go", "run", "main.go"] 
