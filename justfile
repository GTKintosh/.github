# Lists the available recipes.
default:
    @just --list

# Checks the Markdown files.
lint:
    npx --yes markdownlint-cli2@0.24.1 "**/*.md"
