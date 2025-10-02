set -euo pipefail

echo "▶️ Ejecutando DDL en la base retail_db..."
psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -f /docker-entrypoint-initdb.d/ddl.sql
echo "✅ Tablas creadas correctamente"
