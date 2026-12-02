
$githubUser = "JinyuBiaoAC"

$services = @(
    "store-front",
    "store-admin",
    "order-service",
    "product-service",
    "makeline-service",
    "ai-service"
)

$context = "docker-desktop"

foreach ($service in $services) {

    $repo = "$githubUser/$service-L8"

    Write-Host "`nChecking $service pipeline..." -ForegroundColor Cyan

    $runId = gh run list --repo "$repo" `
        --workflow ci_cd.yaml --branch main `
        --limit 1 --json databaseId `
        --jq '.[0].databaseId'

    if ($LASTEXITCODE -ne 0 -or -not $runId) {
        Write-Warning "Cannot find workflow run for $service"
        continue
    }

    $result = gh run view $runId --repo "$repo" --json jobs

    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Cannot retrieve workflow results"
        continue
    }

    $jobs = ($result | ConvertFrom-Json).jobs

    $passed = $true

    foreach ($name in @("Build", "Test", "Release")) {
        $job = $jobs | Where-Object { $_.name -eq $name }

        if (-not $job -or $job.conclusion -ne "success") {
            $passed = $false
        }
    }

    if (-not $passed) {
        Write-Warning "Pipeline not successful. Skipping $service"
        continue
    }

    Write-Host "Build, Test and Release successful." -ForegroundColor Green

    kubectl --context $context rollout restart "deployment/$service"

    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Deployment restart failed: $service"
        continue
    }

    kubectl --context $context rollout status "deployment/$service" --timeout=180s

    if ($LASTEXITCODE -eq 0) {
        Write-Host "$service deployed successfully!" -ForegroundColor Green
    } else {
        Write-Warning "Rollout failed: $service"
    }
}

kubectl --context $context get deployments
