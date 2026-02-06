# Specifying base image
FROM python:3.10-slim

# Setting working directory inside container
WORKDIR /app

# Copy application file into container
COPY app.py ./

# Copy ML model file into container
COPY spam_classifier_model.pkl ./

# Copy vectorizer file into container
COPY tfidf_vectorizer.pkl ./

# Copy HTML templates folder
COPY templates templates

# Install required python libraries with retry and extended timeout
RUN pip install --no-cache-dir \
    --default-timeout=1000 \
    --retries 5 \
    flask scikit-learn joblib

# Expose port used by Flask app
EXPOSE 5000

# Command to start app when container runs
CMD ["python", "app.py"]
