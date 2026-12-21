FROM golang:1.26.5-alpine AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -o /out/authrail-gateway-adapter ./cmd/authrail-gateway-adapter

FROM alpine:3.23 AS gateway-adapter
ARG VERSION=development
ARG REVISION=unknown
LABEL org.opencontainers.image.version=$VERSION org.opencontainers.image.revision=$REVISION
RUN apk add --no-cache ca-certificates && mkdir -p /var/lib/authrail-gateway && \
    chown 65532:65532 /var/lib/authrail-gateway && chmod 700 /var/lib/authrail-gateway
COPY --from=build /out/authrail-gateway-adapter /usr/local/bin/authrail-gateway-adapter
USER 65532:65532
ENTRYPOINT ["/usr/local/bin/authrail-gateway-adapter"]

FROM cr.agentgateway.dev/agentgateway:v1.7.0@sha256:60216aafb03d37f94e952ff3d51d2f630a65b10ecaebdc0a864882f92610c45b AS gateway
ARG VERSION=1.7.0
ARG REVISION=unknown
LABEL org.opencontainers.image.version=$VERSION org.opencontainers.image.revision=$REVISION
COPY --from=build /out/authrail-gateway-adapter /usr/local/bin/authrail-gateway-health
