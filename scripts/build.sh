set -euo pipefail
cd "$(dirname "$0")/.."
docker build -t dwh-solution:latest .
echo "Built dwh-solution:latest"
