# ---------- Build ----------
FROM golang:1.27-alpine AS builder

WORKDIR /src

COPY go.work go.work.sum* ./
COPY go.mod ./
COPY agents/host/go.mod agents/host/go.sum* agents/host/

RUN go mod download all

COPY main.go ./
COPY agents/host/ agents/host/

RUN CGO_ENABLED=0 go build \
    -trimpath -ldflags="-s -w" -o /out/host .

# ---------- Runtime ----------
FROM alpine:3.24.3

RUN apk add --no-cache ca-certificates && \
    addgroup -g 1000 agent && adduser -u 1000 -G agent -S agent

COPY --from=builder /out/host /usr/local/bin/host

USER agent

ENTRYPOINT ["/usr/local/bin/host"]
