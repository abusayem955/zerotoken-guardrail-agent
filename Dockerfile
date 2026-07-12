FROM python:3.11-slim

WORKDIR /app

# Install standard networking tools and upgrade pip
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir --upgrade pip

# Install complete binary wheels without skipping dependencies
RUN pip install --no-cache-dir --only-binary=:all: openai streamlit

COPY router_engine.py .

EXPOSE 8501

CMD ["streamlit", "run", "router_engine.py", "--server.port=8501", "--server.address=0.0.0.0"]