FROM python:3.12-slim

ENV PORT=8080
WORKDIR /app

COPY app.py .

USER 10001:10001
EXPOSE 8080

CMD ["python", "app.py"]
