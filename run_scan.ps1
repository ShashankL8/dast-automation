# DAST Automated Scan
Write-Host "Starting ZAP Docker containers..."
docker-compose down
docker-compose up -d
Start-Sleep -Seconds 10
Write-Host "Running security scan..."
docker exec $(docker ps -q --filter "ancestor=owasp/zap2docker-stable") zap-full-scan.py -t http://testphp.vulnweb.com -I -j -T 10 -r zap-report.html
docker-compose down
Write-Host "Scan completed! Check zap-report.html"