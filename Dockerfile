FROM python:3.13-slim

WORKDIR /app
COPY main.py .

EXPOSE 8002

CMD ["python", "main.py"]