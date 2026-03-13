# workshop-1-docker
Repo with materials for docker workshop

## Part 1 - Docker Install

Install docker from https://www.docker.com/products/docker-desktop/
 
## Part 2 - Running local ML Workspace

In the terminal move into `example-1-docker` folder and run the `build.ps1` and `start.ps1` scripts.

```
cd ./example-1-docker
./build.ps1
./start.ps1
```

**Note:** If your Windows host does not allow you to execute aws.ps1 script, open PowerShell 
as administrator and run the following command:
```
set-executionpolicy remotesigned
```

Navigate to http://localhost:8888

Open Jupyter terminal and source `setup_env.sh` file to create a new conda environment
```
. ./setup_env.sh
```

## Part 3 - Running multiple containers with Docker Compose

In the terminal move into `example-2-docker-docker-compose` folder and run the `build.ps1` and `start.ps1` scripts.

```
cd ./example-2-docker-compose
./build.ps1
./start.ps1
```

Navigate to http://localhost:8888/lab/tree/demo-api.ipynb

Run the example notebook.

Navigate to http://localhost:8001/docs

Update API source code and refresh.
