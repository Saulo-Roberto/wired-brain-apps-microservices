$ErrorActionPreference = "Stop"

New-Item -ItemType Directory -Force -Path "secrets" | Out-Null
Copy-Item "secrets/db_password.txt.example" "secrets/db_password.txt" -Force
Copy-Item "secrets/application.properties.example" "secrets/application.properties" -Force

Write-Host "Archivos locales de secretos creados correctamente."
Write-Host "Ya puede ejecutar: docker compose up --build -d"
