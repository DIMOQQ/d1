from fastapi import FastAPI

def create_app(): 
    return FastAPI(
        title="My API",
        description="This is my API built with FastAPI",
        version="1.0.0",
        docs_url="/api/docs",
    )