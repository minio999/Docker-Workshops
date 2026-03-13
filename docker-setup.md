# Docker Setup (Windows)

Install Docker Desktop 4.22.1 (later releases have some issues with building images)

## Download installer

https://desktop.docker.com/win/main/amd64/118664/Docker%20Desktop%20Installer.exe

## Install

In configuration wizard make sure the `Use WSL2 Instead of Hyper-V` is checked

Installation may take ~10min

## Configure

### Disable automatic startup

Disable Docker on windows startup (no need for running it when you don't use it)

`Task Manager -> Startup apps -> right-click on 'Docker Desktop' and select 'disable'`

### Set Memory & CPU quotas

Create a file

`C:\Users\your.username\.wslconfig`

Make sure that this file has no extension - in `File Explorer Options -> View -> uncheck 'Hide extensions for known file types'`

Inside the file copy paste
```
[wsl2]
memory=8GB
processors=4
swap=0
```

### Update WSL

Open powershell and run:

`wsl --update`

Restart PC

## Verify

Start Docker Desktop

In powershell run:

`wsl --list`

It should print
```
docker-desktop-data
docker-desktop
```

Run:

`docker run -it --rm busybox`

The image should be pulled and your terminal should start with a UNXI prompt "#"

Run:

`free -h`

It should display around 8GB total memory (or whatever value you set in .wslconfig)
