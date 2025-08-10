FROM python:3.10-slim-buster

WORKDIR /usr/src/dbt

# Install the dbt Postgres adapter. This step will also install dbt-core
RUN pip install --upgrade pip && \
    pip install dbt-core dbt-postgres && \
    pip install pytz

# Install dbt dependencies (as specified in packages.yml file)
# Build seeds, models and snapshots (and run tests wherever applicable)
CMD ["sh", "-c", "dbt deps && dbt build --profiles-dir ./profiles && sleep infinity"]