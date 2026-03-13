# Image name in format {current user}/{repo name}
$IMAGE=(whoami).split("\")[1] + "/" + $(Split-Path -path ${PWD} -Leaf)

docker build -t $IMAGE -f "./workspace.Dockerfile" .
