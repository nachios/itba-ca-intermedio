# Partimos de Postgres 12.7 oficial
FROM postgres:12.7

# Variables de entorno (mismo que tu docker-compose)
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=postgres
ENV POSTGRES_DB=retail_db

# Copiamos SQL y script bash dentro de la imagen
COPY sql/ddl.sql /docker-entrypoint-initdb.d/ddl.sql
COPY scripts/run_ddl.sh /docker-entrypoint-initdb.d/run_ddl.sh

# Damos permisos de ejecución al script
RUN chmod +x /docker-entrypoint-initdb.d/run_ddl.sh
