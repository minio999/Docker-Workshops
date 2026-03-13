ARG PYTHON_VERSION="3.12"

# STAGE 1 - application install
FROM python:${PYTHON_VERSION}-slim AS compile-image

RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY --chown=root:root api-example /tmp/api-example

RUN pip3 install --no-cache-dir /tmp/api-example && rm -rf /tmp/*

# STAGE 2 - image setup
FROM python:${PYTHON_VERSION}-slim AS build-image

ENV USER tutorial
ENV UID 1001
ENV GROUP tutorial
ENV GID 1001
RUN addgroup --gid $GID $GROUP && adduser --uid $UID --gid $GID $USER

ENV HOME /home/$USER

WORKDIR $HOME

COPY --from=compile-image --chown=$UID:$GID /opt/venv /opt/venv

USER $UID:$GID

ENV PATH="/opt/venv/bin:$PATH"

# Copy backend source code (to enable mounting volume and reload with changes on host)
COPY --chown=$UID:$GID api-example .
RUN pip3 install -e .

ENV BACKEND_PORT=8001

CMD ["sh", "-c", "python -m uvicorn src.api_example.main:app --host 0.0.0.0 --port ${BACKEND_PORT} --reload"]
