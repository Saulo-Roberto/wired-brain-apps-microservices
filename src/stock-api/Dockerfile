FROM golang:1.23-alpine AS builder
ENV CGO_ENABLED=0

WORKDIR /go/stock-api
COPY ./src/go.mod .
RUN go mod download

COPY ./src .
RUN go mod tidy && go build -o /server

# app
FROM alpine:3.20

EXPOSE 8080
CMD ["/app/server"]

WORKDIR /app
COPY --from=builder /server .