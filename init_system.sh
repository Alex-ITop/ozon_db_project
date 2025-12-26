# init_system.sh
#!/bin/bash
echo "=== Initializing Ozon Analytics System ==="

# 1. Start infrastructure
echo "Starting Docker containers..."
docker-compose up -d

# 2. Wait for services
echo "Waiting for ClickHouse..."
sleep 30

# 3. Initialize ClickHouse database
echo "Creating database and tables..."
docker exec clickhouse-server clickhouse-client --query "
CREATE DATABASE IF NOT EXISTS ozon_analytics;

CREATE TABLE IF NOT EXISTS ozon_analytics.ecom_offers (
    offer_id String,
    price Decimal(10, 2),
    seller_id String,
    category_id String,
    vendor String
) ENGINE = ReplacingMergeTree()
ORDER BY (category_id, seller_id, vendor, offer_id);
"

# 4. Load sample data
echo "Loading sample data..."

echo "=== System Ready ==="
echo "Grafana: http://localhost:3000 (admin/admin)"
echo "ClickHouse: http://localhost:8123"
echo "Prometheus: http://localhost:9090"