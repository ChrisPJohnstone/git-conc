BINARY           ?= git-conc
GOPATH           := $(shell go env GOPATH)
GOBIN            := $(shell go env GOBIN)

ifeq ($(GOBIN),)
	INSTALL_DIR=$(GOPATH)/bin
else
	INSTALL_DIR=$(GOBIN)
endif

.PHONY: flake clean install uninstall test lint check

$(BINARY): $(shell find . -type f -name '*.go')
	go build -o $(BINARY) .

flake:
	nix build

clean:
	rm -rf $(BINARY) result
	go clean

install:
	go install .

uninstall:
	rm -f $(INSTALL_DIR)/$(BINARY)

test:
	go test -race ./...

lint:
	golangci-lint run

check: test lint
