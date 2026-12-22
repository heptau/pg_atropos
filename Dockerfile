FROM golang:1.27-alpine AS builder
WORKDIR /build
COPY go.mod main.go VERSION ./
RUN CGO_ENABLED=0 go build -ldflags "-s -w -X main.version=$(cat VERSION)" -o pg_atropos .

FROM alpine:3.25
RUN apk add --no-cache postgresql19-client
COPY --from=builder /build/pg_atropos /usr/local/bin/
WORKDIR /work
USER nobody
ENTRYPOINT ["pg_atropos"]
CMD ["--help"]
