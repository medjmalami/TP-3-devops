ARG UV_IMAGE=ghcr.io/astral-sh/uv:0.11.3
FROM ${UV_IMAGE} AS uv-bin

FROM python:3.12-slim AS base

COPY --from=uv-bin /uv /usr/local/bin/uv
WORKDIR /code
ENV UV_PYTHON_DOWNLOADS=never \
    UV_NO_CACHE=1 \
    PATH="/code/.venv/bin:$PATH"
COPY pyproject.toml uv.lock README.md ./

FROM base AS test
RUN uv sync --locked
COPY main.py test_main.py ./
CMD ["pytest", "-v"]

FROM base AS runtime
RUN uv sync --locked --no-dev
COPY main.py ./
EXPOSE 8000
CMD ["fastapi", "run", "main.py", "--host", "0.0.0.0", "--port", "8000"]
