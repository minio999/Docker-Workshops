# Container name generated from the parent folder (repo) name
$CONTAINER=$(Split-Path -path ${PWD} -Leaf)
# Image name in format {current user}/{repo name}
$IMAGE=(whoami).split("\")[1] + "/" + $CONTAINER

# Ensure container is not running
(docker stop $CONTAINER) 2> $null

# Run docker container
docker run `
    --name $CONTAINER `
    -p 8888:8080 `
    -v "${PWD}:/workspace" `
    --rm `
    $IMAGE
