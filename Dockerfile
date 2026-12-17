#The base image we build upon is python which runs on a small linux 
FROM python:3.12-slim
WORKDIR /app

#Copying the requirements.txt file in this folder (".") , in /app (inside docker)
COPY requirements.txt .

#Installing the dependencies mentioned in requirements.txt file
RUN pip install -r requirements.txt

#Copying the app script in this folder (".") , in /app (inside docker)
COPY app.py .

#python is the programm to run and app.py is the script to run, its equivalent to  python app.py
CMD ["python", "app.py"]  