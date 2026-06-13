# ====================================================================
# PHASE 1: ENTERPRISE ACTIVE DIRECTORY FOREST PROMOTION AUTOMATION
# ====================================================================

Write-Host "[*] Initializing Active Directory Services Deployment..." -ForegroundColor Cyan

# 1. Install the core Active Directory feature and management tools binaries
Import-Module ServerManager
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

# 2. Promote the headless Windows Server instance to a Root Domain Controller
Install-ADDSForest `
    -CreateDnsDelegation:$false `
    -DatabasePath "C:\Windows\NTDS" `
    -DomainMode "WinThreshold" `
    -DomainName "CyberCorp.local" `
    -DomainNetbiosName "CYBERCORP" `
    -LogPath "C:\Windows\NTDS" `
    -SysVolPath "C:\Windows\SYSVOL" `
    -Force:$true
