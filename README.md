# Oracle Database Docker Setup (`OScript.sql`)

This project packages Oracle AI Database Free (`gvenzl/oracle-free:slim-faststart`) with [OScript.sql](./OScript.sql) so the `ora1` schema and sample tables are automatically initialized on first container startup.

## Files

- `Dockerfile` — Builds the custom Oracle image (`oracle-oscript:latest`) with `ORACLE_PASSWORD=oracle`, copies `OScript.sql` to `/opt/oracle/OScript.sql`, and registers `init-schema.sh`.
- `init-schema.sh` — Runs `OScript.sql` against `FREEPDB1` (`TWO_TASK=localhost:1521/FREEPDB1`) using `sqlplus` during container initialization.
- `OScript.sql` — Creates role `ora`, user `ora1`, and the HR/sample schema tables and data.

## Quick Start

### 1. Build the Docker Image

```bash
docker build -t oracle-oscript:latest .
```

### 2. Run the Container

```bash
docker run -d --name oracle-oscript-db -p 1521:1521 oracle-oscript:latest
```

Watch initialization progress (wait until `DATABASE IS READY TO USE!`):

```bash
docker logs -f oracle-oscript-db
```

## Connection Details

| Setting | Value |
| --- | --- |
| **Hostname** | `localhost` |
| **Port** | `1521` |
| **Service Name** | `FREEPDB1` |
| **Username** | `ora1` |
| **Password** | `ora1` |
| **SYS Password** | `oracle` |

### Connect with Oracle SQL Developer

1. Click **New Connection** (`+`).
2. Fill in the fields:
   - **Name**: `oracle-oscript`
   - **Username**: `ora1`
   - **Password**: `ora1`
   - **Connection Type**: `Basic`
   - **Hostname**: `localhost`
   - **Port**: `1521`
   - Select **Service name** (not SID): `FREEPDB1`
3. Click **Test** (`Status: Success`), then **Connect**.

> **Note:** Use **Service name** = `FREEPDB1` rather than **SID**, because `ora1` is created in the `FREEPDB1` pluggable database. To connect as `SYS`, use Username `sys`, Role `SYSDBA`, Password `oracle`, and Service name `FREEPDB1` (or `FREE` for the root container).

### Connect with SQL*Plus (inside the container)

```bash
docker exec -it oracle-oscript-db sqlplus ora1/ora1@localhost:1521/FREEPDB1
```

## Schema Overview

Tables created in the `ora1` schema:

- `REGIONS`
- `COUNTRIES`
- `LOCATIONS`
- `DEPARTMENTS`
- `JOBS`
- `EMPLOYEES`
- `JOB_HISTORY`
- `JOB_GRADES`

## Container Management

```bash
# Stop the container
docker stop oracle-oscript-db

# Start an existing container
docker start oracle-oscript-db

# Remove the container (resets database state on next docker run)
docker rm -f oracle-oscript-db
```
