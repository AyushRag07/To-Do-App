FROM python:3.13-slim

# Prevent Python from writing .pyc files and ensure logs output immediately
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

COPY requirements.txt /app/

WORKDIR /app

RUN pip install --upgrade pip && pip install --no-cache-dir -r requirements.txt
COPY . /app/

# Expose port 8000 for the Django server
EXPOSE 8000

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
