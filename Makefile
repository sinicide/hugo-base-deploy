ifneq (,$(wildcard ./.env))
    include .env
    export
endif
CONTAINER_PREFIX := $(shell whoami)

build:
	DOCKER_BUILDKIT=1 docker build . --no-cache -t ${CONTAINER_PREFIX}-hugo-server:latest \
					--build-arg DART_SASS_VERSION=${DART_SASS_VERSION} \
					--build-arg HUGO_VERSION=${HUGO_VERSION}
site.new:
	echo "Creating bare Hugo site..."
	mkdir -p ./src ./generated
	docker run --name "${CONTAINER_PREFIX}-hugo-server" \
		--rm \
		-v "./src:/hugo/src" \
		-v "./generated:/hugo/dest" \
		-e TZ=${TZ} \
		-e EXEC=new \
		-e HUGO_ENVIRONMENT=${HUGO_ENVIRONMENT} \
		-e CGO_ENABLED=0 \
		${CONTAINER_PREFIX}-hugo-server:latest

site.build:
	echo "Generating Hugo static files..."
	mkdir -p ./generated
	docker run --name "${CONTAINER_PREFIX}-hugo-server" \
		--rm \
		-v "./src:/hugo/src" \
		-v "./generated:/hugo/dest" \
		-e TZ=${TZ} \
		-e HUGO_ENVIRONMENT=${HUGO_ENVIRONMENT} \
		-e EXEC=build \
		${CONTAINER_PREFIX}-hugo-server:latest

server.start:
	 echo "Starting Hugo Server..."
	 docker run -d --name "${CONTAINER_PREFIX}-hugo-server" \
		 --rm \
		 -p "1313:1313" \
		 -h ${CONTAINER_PREFIX}-hugo-server \
		 -v "./src:/hugo/src" \
		 -v "./generated:/hugo/dest" \
		 -e HUGO_ENVIRONMENT=${HUGO_ENVIRONMENT} \
		 -e TZ=${TZ} \
		 ${CONTAINER_PREFIX}-hugo-server:latest
	 echo "Hugo Server running at http://localhost:1313/"

server.stop:
	 echo "Stopping Hugo Server..."
	 docker stop ${CONTAINER_PREFIX}-hugo-server

clean:
	docker stop ${CONTAINER_PREFIX}-hugo-server
	echo "Removing Container Image: ${CONTAINER_PREFIX}-hugo-server:latest"
	docker image rm ${CONTAINER_PREFIX}-hugo-server:latest
