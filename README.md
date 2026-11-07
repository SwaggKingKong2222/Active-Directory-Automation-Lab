# Active Directory Deployment and Automation Lab (Microsoft Azure)
A PowerShell-based deployment of an Active Directory domain (CyberCorp.local) on a Windows Server 2022 Core VM in Microsoft Azure.

## Project Overview
I built this lab to practice setting up and managing a Windows domain without the graphical interface. Two PowerShell scripts promote the domain controller, create the OU structure, and bulk-create user accounts. Windows Server Core has a smaller footprint and attack surface than the full GUI install.

## Core Implementations
- **Server Core deployment:** Windows Server 2022 Core running in Azure, managed through PowerShell.
- **Automated provisioning:** 01_Deploy-ADForest.ps1 promotes the forest root for CyberCorp.local, and 02_Create-CorporateStructure.ps1 creates 9 OUs and 5 user accounts, each with a temporary password and a forced password change at first logon.
- **Tiered admin OU design:** Separate OUs for Tier 0 (Domain Admins), Tier 1 (Server Admins), and Tier 2 (Workstation Admins), to keep privileged accounts organized by tier.

## Repository Architecture
├── scripts/
│   ├── 01_Deploy-ADForest.ps1           # Promotes the forest root
│   └── 02_Create-CorporateStructure.ps1 # Creates the OUs and bulk-creates users
└── README.md                           

## Technical Skills Demonstrated
- **Windows Server Core administration**
- **PowerShell scripting for Active Directory**
- **OU design and privileged account separation**
- **Azure VM deployment**
