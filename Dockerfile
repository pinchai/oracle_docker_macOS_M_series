FROM gvenzl/oracle-free:slim-faststart

ENV ORACLE_PASSWORD=oracle

COPY --chmod=644 OScript.sql /opt/oracle/OScript.sql
COPY --chmod=755 init-schema.sh /container-entrypoint-initdb.d/01-init-schema.sh
