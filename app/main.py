from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"status":"ok", "message":"Welcome to DevOps API Project"}

@app.get("/health")
def read_health():
    return {"status":"ok", "message":"API is healthy"}

