1. Docker run image name: if an image is not there , it pulls it from a registery like dockerhub then runs it,otherwise, it runs it directly 

2. docker ps --all -> lists all containers including:
      -Running Containers, Stopped containers, Exited containers, Created but never started containers

3. docker images   -> List of local images
4. docker container rm container name or id       -> removing a container
5. docker image rm image tag or id ---> removing an image 

6. docker run --rm image tag ---> Run the image then automatically remove the container 
Rmq: remove the container first if its running then the image 

7. Interacting with the Container's shell: 
docker run --rm -it --entrypoint sh container name 
#-it --> gives a terminal to interact with with open inputs inside
#sh = the container powershell
#entrypoint 

8. Override a container base command CMD
--> docker run --rm image name -c "print("hi")"
--> it will show only the hi

9. env variable : -e NAME=Rayan as an argument 
docker run --rm -e NAME=Rayan my-new-python-app:env_variables




HOW TO BUILD AN IMAGE FROM A DOCKERFILE? $
---> docker build -t ("Tag") tag name -f dockerfile . 
the . is the builder context : it looks inside the current project, and can use any files like app.py in order to run the commands in docker file like COPY app.py command