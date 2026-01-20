ARG UV_VER = "0.9.26"
# Use an official Python runtime as a parent image
FROM python:3.13-slim-trixie AS python-builder
COPY --from=ghcr.io/astral-sh/uv:${UV_VER} /uv /uvx /bin/

COPY ./app /app

# Disable development dependencies
ENV UV_NO_DEV=1

# Set the working directory in the container
WORKDIR /app
RUN uv sync --locked


# Expose the port the API runs on (commonly 8000 for web APIs)
EXPOSE 8000

CMD ["uvicorn", "main:app"]
