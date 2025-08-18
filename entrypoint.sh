#!/bin/sh

HUGO_ARGS="--bind 0.0.0.0 --watch --disableFastRender --gc --ignoreCache --noHTTPCache --cleanDestinationDir"

# Git log detected dubious ownership Issue, workaround with the following
git config --global --add safe.directory '*'

# Configure Log Level
if [ ! -z "${LOG_LEVEL}" ]; then
    case "${LOG_LEVEL}" in
        "debug")
            HUGO_ARGS="${HUGO_ARGS} --logLevel debug"
            ;;
        "warn")
            HUGO_ARGS="${HUGO_ARGS} --logLevel warn"
            ;;
        "error")
            HUGO_ARGS="${HUGO_ARGS} --logLevel error"
            ;;
    esac
fi

# Include Draft content
if [ "${DRAFT_CONTENT}" == true ]; then
    HUGO_ARGS="${HUGO_ARGS} --buildDrafts"
fi

# Include Expired content
if [ "${EXPIRED_CONTENT}" == true ]; then
    HUGO_ARGS="${HUGO_ARGS} --buildExpired"
fi

# Include Future content
if [ "${FUTURE_CONTENT}" == true ]; then
    HUGO_ARGS="${HUGO_ARGS} --buildFuture"
fi

if [ -z "${HUGO_BUILD_ENVIRONMENT}" ]; then
    printf "\nMissing Environment Variable: HUGO_BUILD_ENVIRONMENT\n"
    exit 1
else
    HUGO_ARGS="${HUGO_ARGS} --environment ${HUGO_BUILD_ENVIRONMENT}"
fi

if [ -z "${HUGO_BUILD_SRC}" ]; then
    printf "\nMissing Environment Variable: HUGO_BUILD_SRC\n"
    exit 1
else
    HUGO_ARGS="${HUGO_ARGS} --source ${HUGO_BUILD_SRC}"
fi

if [ -z "${HUGO_BUILD_DEST}" ]; then
    printf "\nMissing Environment Variable: HUGO_BUILD_DEST\n"
    exit 1
else
    HUGO_ARGS="${HUGO_ARGS} --destination ${HUGO_BUILD_DEST}"
fi

case "$EXEC" in
    "new")
        # New Site
        hugo new site ${HUGO_BUILD_SRC} 
        ;;
    "build")
        # Build
        hugo build ${HUGO_ARGS}
        ;;
    "version")
        # Version
        hugo version
        ;;
    *)
        # Hugo Live Server
        hugo server ${HUGO_ARGS}
        ;;
esac
