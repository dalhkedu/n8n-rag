FROM ollama/ollama:latest

ARG MODEL_NAME=llama3.2

RUN /bin/sh -c "ollama serve & sleep 5 && ollama pull ${MODEL_NAME}"

CMD ["ollama", "serve"]