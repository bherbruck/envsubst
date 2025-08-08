FROM golang:alpine AS builder
RUN go install github.com/a8m/envsubst/cmd/envsubst@v1.4.3

FROM scratch
COPY --from=builder /go/bin/envsubst /envsubst
