GOBIN ?= $(shell go env GOPATH)/bin
export PATH := $(GOBIN):$(PATH)

GO_PKGS := ./cmd/... ./internal/... ./test/...

.PHONY: setup check run test-integration fmt

setup:
	go mod download
	go install github.com/sqlc-dev/sqlc/cmd/sqlc@latest
	go install github.com/pressly/goose/v3/cmd/goose@latest
	go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@latest
	cd web && npm ci
	git config core.hooksPath .githooks
	go build $(GO_PKGS)

check:
	golangci-lint fmt --diff $(GO_PKGS)
	golangci-lint run $(GO_PKGS)
	go test $(GO_PKGS)
	cd web && npm run lint && npm test

fmt:
	golangci-lint fmt $(GO_PKGS)
	cd web && npx prettier --write .

run:
	docker compose -f deploy/compose/docker-compose.yml up --build

test-integration:
	go test -tags=integration ./test/...
