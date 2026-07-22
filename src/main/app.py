from fastapi import FastAPI

app = FastAPI(title="Evaluacion Tecnica")


@app.get("/health")
def health():
    return {"status": "ok"}
