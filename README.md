# hugo-base-deploy

Template base for hugo deployment. Clone to build hugo site deployments. Allows you to build a skeleton site, run a hugo server for local development.

## Clone this Repo

Clone this repo to begin your own hugo deployment.

```
git clone https://github.com/sinicide/hugo-base-deploy
```

## Modify .env

You should modify the `.env` file to ensure you are setting an appropriate value for the timezone, it will default to `America/Chicago` otherwise. You should also set the `HUGO_ENVIRONMENT` variable as well if you want to deploy a specific `--environment`

## Build Docker Image

Build the docker image via Docker's buildx

```
make build
```

## Generate New Hugo Site

If you are starting from scratch you can generate some hugo boilerplate stuff. This will run the docker container to generate hugo boilerplate files in the `./src` directory.

```
make site.new
```

## Start Local Hugo Server

If you have a Hugo site files within the `./src` directory you can run the docker container to load a live version.

```
make server.start
```

## Stop Local Hugo Server

Stopping the container

```
make server.stop
```

## Generate Hugo Files

You can generate the static files with the following.

```
make site.build
```
