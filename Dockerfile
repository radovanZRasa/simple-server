FROM go:1.25 as builder
WORKDIR /app
COPY . .
RUN go build -o main .

FROM alpine
WORKDIR /app
COPY --from=builder /app/main .
EXPOSE 8080
CMD ["main"]