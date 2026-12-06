FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /app/data /app/sessions
RUN python -c "import db, bot, core"

CMD ["python", "main.py"]
