# Oracle Database Docker Setup (`OScript.sql`)

This project packages Oracle AI Database Free (`gvenzl/oracle-free:slim-faststart`) with [OScript.sql](./OScript.sql) so the `ora1` schema and sample tables are automatically initialized on first container startup.

## Files

- `Dockerfile` — Builds the custom Oracle image (`oracle-oscript:latest`) with `ORACLE_PASSWORD=oracle`, copies `OScript.sql` to `/opt/oracle/OScript.sql`, and registers `init-schema.sh`.
- `init-schema.sh` — Runs `OScript.sql` against `FREEPDB1` (`TWO_TASK=localhost:1521/FREEPDB1`) using `sqlplus` during container initialization.
- `OScript.sql` — Creates role `ora`, user `ora1`, and the HR/sample schema tables and data.

## Quick Start (macOS / Linux / Windows)

The base image (`gvenzl/oracle-free:slim-faststart`) supports both `linux/amd64` and `linux/arm64`.

### macOS (Apple Silicon / Intel) & Linux

1. Install Docker Desktop (macOS) or Docker Engine (Linux).
2. Clone the repo and enter the directory:
   ```bash
   git clone https://github.com/pinchai/oracle_docker_macOS_M_series.git
   cd oracle_docker_macOS_M_series
   ```
3. Build the Docker image:
   ```bash
   docker build -t oracle-oscript:latest .
   ```
4. Run the container:
   ```bash
   docker run -d --name oracle-oscript-db -p 1521:1521 oracle-oscript:latest
   ```
5. Watch initialization progress (wait until `DATABASE IS READY TO USE!`):
   ```bash
   docker logs -f oracle-oscript-db
   ```

> **Linux note:** If your user is not in the `docker` group, prefix `docker` commands with `sudo`.

### Windows (PowerShell / WSL 2)

1. Install **Docker Desktop for Windows** with the **WSL 2** backend enabled (Linux containers mode, which is the default).
2. Clone the repo with LF line endings preserved for shell scripts and enter the directory:
   ```powershell
   git clone -c core.autocrlf=false https://github.com/pinchai/oracle_docker_macOS_M_series.git
   cd oracle_docker_macOS_M_series
   ```
3. Build the Docker image:
   ```powershell
   docker build -t oracle-oscript:latest .
   ```
4. Run the container:
   ```powershell
   docker run -d --name oracle-oscript-db -p 1521:1521 oracle-oscript:latest
   ```
5. Watch initialization progress (wait until `DATABASE IS READY TO USE!`):
   ```powershell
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

> **Note:** Use **Service name** = `FREEPDB1` rather than **SID**, because `ora1` is created in the `FREEPDB1` pluggable database.

#### Login as `SYS` (SQL Developer)

1. Click **New Connection** (`+`).
2. Fill in the fields:
   - **Name**: `oracle-sys`
   - **Username**: `sys`
   - **Role**: `SYSDBA` *(required for `sys`)*
   - **Password**: `oracle`
   - **Connection Type**: `Basic`
   - **Hostname**: `localhost`
   - **Port**: `1521`
   - Select **Service name** (not SID): `FREEPDB1` *(use `FREE` for the root container `CDB$ROOT`)*
3. Click **Test** (`Status: Success`), then **Connect**.

### Connect with SQL*Plus (inside the container)

As `ora1`:

```bash
docker exec -it oracle-oscript-db sqlplus ora1/ora1@localhost:1521/FREEPDB1
```

As `SYS` (pluggable database `FREEPDB1`):

```bash
docker exec -it oracle-oscript-db sqlplus sys/oracle@localhost:1521/FREEPDB1 as sysdba
```

As `SYS` (root container `CDB$ROOT` via local OS authentication):

```bash
docker exec -it oracle-oscript-db sqlplus / as sysdba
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
