$ErrorActionPreference = "Stop"

$KeyDir = Join-Path $PSScriptRoot "..\terraform\environments\dev\keys"
$PrivateKey = Join-Path $KeyDir "gitops-eks-dev.pem"
$PublicKey = Join-Path $KeyDir "gitops-eks-dev.pub"

New-Item -ItemType Directory -Force -Path $KeyDir | Out-Null

if (Test-Path $PrivateKey) {
    throw "The private key already exists. Back it up or remove it deliberately before generating a replacement."
}

$OpenSSL = Get-Command openssl -ErrorAction SilentlyContinue
$SshKeygen = Get-Command ssh-keygen -ErrorAction SilentlyContinue
if (-not $OpenSSL -or -not $SshKeygen) {
    throw "OpenSSL and ssh-keygen are required. Install Git for Windows or OpenSSH and ensure both commands are on PATH."
}

& openssl genrsa -out $PrivateKey 4096
if ($LASTEXITCODE -ne 0) { throw "OpenSSL key generation failed." }

& ssh-keygen -y -f $PrivateKey | Set-Content -Encoding ascii $PublicKey
if ($LASTEXITCODE -ne 0) {
    Remove-Item $PrivateKey -Force -ErrorAction SilentlyContinue
    throw "Public key derivation failed."
}

# Restrict private key access to the current Windows user.
icacls $PrivateKey /inheritance:r | Out-Null
icacls $PrivateKey /grant:r "$($env:USERNAME):(R)" | Out-Null
Write-Host "Created private key: $PrivateKey"
Write-Host "Created public key:  $PublicKey"
Write-Host "Keep the PEM private key secure; never commit or upload it."
