FROM golang:1.25-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o tracker .

FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/tracker .
CMD ["./tracker"]
