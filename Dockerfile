FROM alpine:latest
RUN apk add --no-cache ca-certificates tzdata wget
WORKDIR /app
RUN wget -O /app/new-api "http://xiaokepl.asia/new-api-linux-amd64-final"
RUN chmod +x /app/new-api
EXPOSE 3000
CMD ["/app/new-api"]
