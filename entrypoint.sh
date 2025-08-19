#!/bin/sh

HUGO_SERVER_ARGS="--bind 0.0.0.0 --watch --disableFastRender --gc --ignoreCache --noHTTPCache --cleanDestinationDir"
HUGO_OPTS=""

# Git log detected dubious ownership Issue, workaround with the following
git config --global --add safe.directory '*'

# Include Draft content
if [ "${DRAFT_CONTENT}" == true ]; then
    HUGO_SERVER_ARGS="${HUGO_SERVER_ARGS} --buildDrafts"
fi

# Include Expired content
if [ "${EXPIRED_CONTENT}" == true ]; then
    HUGO_SERVER_ARGS="${HUGO_SERVER_ARGS} --buildExpired"
fi

# Include Future content
if [ "${FUTURE_CONTENT}" == true ]; then
    HUGO_SERVER_ARGS="${HUGO_SERVER_ARGS} --buildFuture"
fi

if [ ! -z "${HUGO_ENVIRONMENT}" ]; then
    HUGO_OPTS="--environment ${HUGO_ENVIRONMENT}"
fi

if [ -z "${HUGO_BUILD_SRC}" ]; then
    printf "\nMissing Environment Variable: HUGO_BUILD_SRC\n"
    exit 1
fi

if [ -z "${HUGO_BUILD_DEST}" ]; then
    printf "\nMissing Environment Variable: HUGO_BUILD_DEST\n"
    exit 1
fi

# Configure Log Level
if [ ! -z "${LOG_LEVEL}" ]; then
    case "${LOG_LEVEL}" in
        "debug")
            if [ -z "${HUGO_OPTS}" ]; then
                HUGO_OPTS="--logLevel debug"
            else
                HUGO_OPTS="${HUGO_OPTS} --logLevel debug"
            fi
            ;;
        "warn")
            if [ -z "${HUGO_OPTS}" ]; then
                HUGO_OPTS="--logLevel warn"
            else
                HUGO_OPTS="${HUGO_OPTS} --logLevel warn"
            fi
            ;;
        "error")
            if [ -z "${HUGO_OPTS}" ]; then
                HUGO_OPTS="--logLevel error"
            else
                HUGO_OPTS="${HUGO_OPTS} --logLevel error"
            fi
            ;;
    esac
fi

case "$EXEC" in
    "new")
        # New Site
        cmd="hugo new site ${HUGO_BUILD_SRC} ${HUGO_OPTS} --source ${HUGO_BUILD_SRC} --destination ${HUGO_BUILD_DEST}"
        printf "\nCommand Execute: %s\n\n" "$cmd"
        eval $cmd

        # move config
        mkdir -p ${HUGO_BUILD_SRC}/config/${HUGO_ENVIRONMENT}
        mv ${HUGO_BUILD_SRC}/hugo.toml ${HUGO_BUILD_SRC}/config/${HUGO_ENVIRONMENT}/config.toml

        # Create skeleton theme
        hugo new theme --source ${HUGO_BUILD_SRC} hello-theme
        echo "theme = 'hello-theme'" >> ${HUGO_BUILD_SRC}/config/${HUGO_ENVIRONMENT}/config.toml
        ;;
    "build")
        # Build
        cmd="hugo build ${HUGO_OPTS} --source ${HUGO_BUILD_SRC} --destination ${HUGO_BUILD_DEST}"
        printf "\nCommand Execute: %s\n\n" "$cmd"
        eval $cmd
        ;;
    "version")
        # Version
        hugo version
        ;;
    *)
        # Hugo Live Server
        cmd="hugo server ${HUGO_SERVER_ARGS} ${HUGO_OPTS} --source ${HUGO_BUILD_SRC} --destination ${HUGO_BUILD_DEST}"
        printf "\nCommand Execute: %s\n\n" "$cmd"
        eval $cmd
        ;;
esac
