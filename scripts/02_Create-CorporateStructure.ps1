Import-Module ActiveDirectory

$TargetOU = "OU=CyberCorp,DC=CyberCorp,DC=local"

if (-not (Get-ADOrganizationalUnit -Filter "Name -eq 'CyberCorp'")) {
    New-ADOrganizationalUnit -Name "CyberCorp" -Path "DC=CyberCorp,DC=local" -Description "Main Corporate Root"
}

$SubOUs = @("Admin_Tiers", "Corporate_Users", "Workstations", "Servers", "Service_Accounts")
foreach ($ou in $SubOUs) {
    if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$ou'" -SearchBase $TargetOU)) {
        New-ADOrganizationalUnit -Name $ou -Path $TargetOU
    }
}

$AdminPath = "OU=Admin_Tiers,$TargetOU"
$Tiers = @("Tier0_DomainAdmins", "Tier1_ServerAdmins", "Tier2_WorkstationAdmins")
foreach ($tier in $Tiers) {
    if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$tier'" -SearchBase $AdminPath)) {
        New-ADOrganizationalUnit -Name $tier -Path $AdminPath
    }
}

$UserOUPath = "OU=Corporate_Users,$TargetOU"
$MockUsers = @(
    @{First="Alice"; Last="Smith"; Dept="IT"; Title="System Administrator"; Sam="asmith"}
    @{First="Bob"; Last="Jones"; Dept="HR"; Title="HR Manager"; Sam="bjones"}
    @{First="Charlie"; Last="Brown"; Dept="Sales"; Title="Account Executive"; Sam="cbrown"}
    @{First="Diana"; Last="Prince"; Dept="Finance"; Title="Financial Analyst"; Sam="dprince"}
    @{First="Evan"; Last="Wright"; Dept="IT"; Title="Helpdesk Technician"; Sam="ewright"}
)

foreach ($User in $MockUsers) {
    if (Get-ADUser -Filter "SamAccountName -eq '$($User.Sam)'") {
        Remove-ADUser -Identity $User.Sam -Confirm:$false
    }
    
    $SecurePassword = ConvertTo-SecureString "InitPass123!#$" -AsPlainText -Force
    
    New-ADUser -Name "$($User.First) $($User.Last)" `
               -SamAccountName $User.Sam `
               -UserPrincipalName "$($User.Sam)@CyberCorp.local" `
               -GivenName $User.First `
               -Surname $User.Last `
               -Department $User.Dept `
               -Title $User.Title `
               -Path $UserOUPath `
               -AccountPassword $SecurePassword `
               -ChangePasswordAtLogon $true `
               -Enabled $true
               
    Write-Host "[+] Provisioned user: $($User.Sam) ($($User.Dept))" -ForegroundColor Cyan
}
