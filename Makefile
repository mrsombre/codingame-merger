BIN_DIR := bin
GOLANGCI_LINT_VERSION := $(shell cat .golangci-lint-version)

# backend
.PHONY: vet test lint setup-lint build

vet:
	go vet ./cmd/... ./internal/...

test:
	go test ./cmd/... ./internal/...

# Runs golangci-lint with .golangci.yml
lint:
	golangci-lint run ./cmd/... ./internal/...

# Installs golangci-lint into $(go env GOPATH)/bin, the version that CI runs
setup-lint:
	go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@$(GOLANGCI_LINT_VERSION)

build:
	mkdir -p $(BIN_DIR)
	go build -ldflags="-w -s" -o $(BIN_DIR)/cgmerge ./cmd/cgmerge
