image_name := "oomapper"
container_name := "oomapper"

[private]
_default:
    @just --list --list-submodules

# Run pre-commit on all files
lint:
    pre-commit run --all --show-diff-on-failure --color always

# Build the docker container
build:
    docker build --tag "{{image_name}}" .

# Run a Bash shell inside the container
shell: build
    docker run --entrypoint /usr/bin/env --rm -it "{{image_name}}" bash

# Create a distrobox container
distrobox: build
    distrobox create --image "{{image_name}}" --name "{{container_name}}" --no-entry

# Export app from distrobox container
app: distrobox
    distrobox enter "{{container_name}}" -- distrobox-export --app Mapper
