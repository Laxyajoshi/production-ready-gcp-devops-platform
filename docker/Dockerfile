
# Use a lightweight Python base image
FROM python:3.12-slim

# Set the working directory inside the container
WORKDIR /app

# Copy dependency file first
COPY application/requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY application/ .

# Application port
EXPOSE 8080

# Start application using Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]
