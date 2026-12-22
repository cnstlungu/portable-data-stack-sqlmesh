FROM python:3.12-slim

COPY --from=ghcr.io/astral-sh/uv:0.14.0 /uv /usr/local/bin/uv

COPY sqlmesh-dbt/requirements.txt /tmp/requirements.txt

RUN uv pip install --no-cache --system -r /tmp/requirements.txt \
    && rm -f /tmp/requirements.txt

WORKDIR /datamart/postcard_company

# The shared dbt model, from https://github.com/cnstlungu/postcard-company-datamart
# at DATAMART_REF. docker-compose.yml supplies it as the postcard_company build
# context, so there is no clone here.
COPY --from=postcard_company . .
RUN rm -f Dockerfile .dockerignore

COPY sqlmesh-dbt/config.py .
COPY sqlmesh-dbt/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

RUN dbt deps

ENTRYPOINT ["/entrypoint.sh"]
