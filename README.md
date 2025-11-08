

"""Hola Amigo API

A simple Python FastAPI application that listens on port 49490 and responds with:

Hola, amigo"""

 1. Run locally (macOS, without Docker)
Install dependencies (in a virtual environment recommended):

python3 -m venv venv
source venv/bin/activate
pip install fastapi uvicorn

2. Start the server: 

uvicorn main:app --host 0.0.0.0 --port 49490

3. Test the API:

curl http://127.0.0.1:49490
# Expected output: Hola, amigo

 4. Run inside Docker (macOS)
Make sure Docker Desktop or Colima is running before you start.

5.Build Docker image:

docker build -t hola-amigo:latest .

6. Run container. Map container port 49490 to host port 49490:

docker run --rm -p 49490:49490 hola-amigo:latest

7. . Test the API (from macOS Terminal):

curl http://127.0.0.1:49490
# Expected output: Hola, amigo


8. Notes for macOS users

Docker Desktop: start it from Applications:

open -a Docker


Colima: start it from terminal

colima start
docker context use colima