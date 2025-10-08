# PowerShell script to help with Railway deployment

# Check if Railway CLI is installed
$railwayInstalled = $null
try {
    $railwayInstalled = Get-Command railway -ErrorAction SilentlyContinue
} catch {
    # Command not found
}

if (-not $railwayInstalled) {
    Write-Host "Railway CLI is not installed. Please install it first:" -ForegroundColor Yellow
    Write-Host "npm i -g @railway/cli" -ForegroundColor Cyan
    Write-Host "Or visit: https://docs.railway.app/develop/cli" -ForegroundColor Cyan
    exit
}

# Check if .env file exists, if not create it from .env.example
if (-not (Test-Path -Path ".env")) {
    if (Test-Path -Path ".env.example") {
        Copy-Item -Path ".env.example" -Destination ".env"
        Write-Host "Created .env file from .env.example. Please edit it with your actual values." -ForegroundColor Yellow
        Write-Host "Press any key to continue after editing..." -ForegroundColor Yellow
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    } else {
        Write-Host "No .env.example file found. Please create a .env file manually." -ForegroundColor Red
        exit
    }
}

# Login to Railway
Write-Host "Logging in to Railway..." -ForegroundColor Cyan
railway login

# Create a new project or link to existing one
$createNew = Read-Host "Do you want to create a new Railway project? (y/n)"

if ($createNew -eq "y") {
    Write-Host "Creating new Railway project..." -ForegroundColor Cyan
    railway init
} else {
    Write-Host "Please select an existing project to link to:" -ForegroundColor Cyan
    railway link
}

# Upload environment variables from .env file
Write-Host "Uploading environment variables from .env file..." -ForegroundColor Cyan
railway variables load .env

# Deploy the application
Write-Host "Deploying application to Railway..." -ForegroundColor Cyan
railway up

# Get the deployment URL
Write-Host "Deployment complete! Getting your application URL..." -ForegroundColor Green
railway status

Write-Host "\nDeployment process completed." -ForegroundColor Green
Write-Host "Note: You may need to wait a few minutes for the deployment to fully complete." -ForegroundColor Yellow
Write-Host "Use 'railway open' to open your application in the browser." -ForegroundColor Cyan