#!/bin/bash
# taric-podman.sh - Helper script for Podman

IMAGE_NAME="taric-cli-tool"

# 1. Check if the image needs to be built
if [[ "$(podman images -q $IMAGE_NAME 2> /dev/null)" == "" ]]; then
  echo "Image not found locally. Building $IMAGE_NAME..."
  # podman build --net=host --secret id=nexus_pass -t taric-cli-tool .
  # podman secret inspect --showsecret --format '{{.SecretData}}' nexus_pass > .tmp_nexus_pass
  NEXUS_PASS=$(podman secret inspect --showsecret --format '{{.SecretData}}' nexus_pass)
  NEXUS_PASS_ENV=${NEXUS_PASS} podman build --net=host \
		--secret id=nexus_pass,env=NEXUS_PASS_ENV \
		-t ${IMAGE_NAME} .
#		--secret id=nexus_pass,src=.tmp_nexus_pass \
#		--build-arg NEXUS_USER=$(NEXUS_USER) \
  rm -f .tmp_nexus_pass
fi

# 2. Argument validation
if [ $# -lt 1 ]; then
    echo "Usage: ./taric-podman.sh <goodsCode> [language]"
    echo "Example: ./taric-podman.sh 1905000000 EL"
    exit 1
fi

# 3. Execute with Podman
# --rm: Clean up container after exit
# --net=host: Optional, use if you have proxy/local DNS issues
podman run --rm "$IMAGE_NAME" "$@"
