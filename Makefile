
app_version ?= $(shell git-version)
NODE_VER ?= 18
IMG ?= swr.cn-east-2.myhuaweicloud.com/titanide/node:${NODE_VER}-bullseye-slim-${app_version}

all: ide-build

help: ## Display this help.
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n"} /^[a-zA-Z_0-9-]+:.*?##/ { printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2 } /^##@/ { printf "\n\033[1m%s\033[0m\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

ide-build:  ## Build docker image with the manager.
	ide build image \
	 --build-arg NODE_VER=${NODE_VER} \
	 -t ${IMG}
