# Active Directory Deployment and Automation Lab (Microsoft Azure)
An automated, infrastructure-as-code deployment of a production-grade Active Directory environment hosted on a headless Windows Server 2022 Core instance in Microsoft Azure.

## Project Overview
This portfolio project demonstrates advanced systems engineering skills by eliminating manual GUI configurations and deploying a secure corporate directory environment entirely through programmatic PowerShell scripting. 

By building this environment on **Windows Server Core**, the project reflects enterprise best practices—reducing system overhead and minimizing the available attack surface for potential adversaries.

## Core Implementations
* **Headless Infrastructure:** Deployed Windows Server 2022 Core in Azure to minimize attack vectors and hardware footprint.
* **Automated Provisioning:** Authored modular scripts standing up the forest architecture, corporate OU paths, and bulk-onboarding user profiles.
* **Tiered Administration Design:** Built separated OU layers supporting a 3-tier identity model (Tier 0: Domain Admins, Tier 1: Server Admins, Tier 2: Workstation Admins) to restrict lateral compromise paths.

## Repository Architecture
├── scripts/
│   ├── 01_Deploy-ADForest.ps1           # Forest root promotion automation
│   └── 02_Create-CorporateStructure.ps1 # Multi-tier OU schema & onboarding loop
└── README.md                            # Portfolio documentation

## Technical Skills Demonstrated
* Infrastructure as Code (IaC) & Cloud Deployment
* Advanced PowerShell Scripting & Directory Automation
* Windows Server Core Administration
* Principles of Privileged Account Isolation
