### Go

- Go version comes from mise (`mise.toml`); `go.mod` holds the minimum.
- One test: `go test ./... -run TestName`. Lint+format: `golangci-lint` (`.golangci.yml`, v2 format).
- Run `go mod tidy` after changing imports.
