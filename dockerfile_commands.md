# Basic Dockerfile Commands

A Dockerfile is a text file containing instructions Docker uses to build an image. Instructions are usually written in the order they should be applied.

## `FROM`

Chooses the base image to build on. A Python image includes Python, so you don’t need Python installed on your computer to run Python in the container.

```dockerfile
FROM python:3.12-slim
```

## `WORKDIR`

Sets the working directory inside the image. Later commands run from this directory. If u dont put it, docker makes it automatically 

```dockerfile
WORKDIR /app
```

## `COPY`

Copies files or folders from your project into the image.

```dockerfile
COPY app.py .
```

This copies `app.py` into the current working directory in the image (here, `/app`).

## `RUN`

Runs a command while building the image. Often used to install dependencies.

```dockerfile
RUN pip install requests
```

For a project with a requirements file:

```dockerfile
COPY requirements.txt .
RUN pip install -r requirements.txt
```

## `CMD`

Sets the default command to run when a container starts. It can be overridden when you run the container.

```dockerfile
CMD ["python", "app.py"]
```

## `ENTRYPOINT`

Sets the main executable for the container. Arguments provided to `docker run` are passed to it.

```dockerfile
ENTRYPOINT ["python", "app.py"]
```

Use `CMD` for a simple default command. `ENTRYPOINT` is useful when the container should always run a particular program.

## `EXPOSE`

Documents the port the application listens on inside the container. By itself, it does not publish the port to your computer.

```dockerfile
EXPOSE 8000
```

To publish it when running the container, use `docker run -p 8000:8000 ...`.

## `ENV`

Sets an environment variable that is available in the running container.

```dockerfile
ENV APP_ENV=production
```

## `ARG`

Defines a build-time variable. Unlike `ENV`, it is primarily available while building the image.

```dockerfile
ARG PYTHON_VERSION=3.12
FROM python:${PYTHON_VERSION}-slim
```

## Example: Simple Python application

Place `Dockerfile` and `app.py` in the same folder:

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
```

Build and run the image:

```powershell
docker build -t my-python-app .
docker run --rm my-python-app
```

The `.` in the build command means Docker uses the current folder as the build context.

HOW TO MAKE A COMMENT IN DOCKER?
---> # not //

MISTAKES TO AVOID:
---> dont write commands that u didnt use in docker 
