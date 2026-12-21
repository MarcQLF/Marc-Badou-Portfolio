<#
.SYNOPSIS
    Provisions OUs, security groups, and users for the marclab.local AD home lab.
.DESCRIPTION
    Run on the domain controller (DC01) in an elevated PowerShell session.
    The password is requested at runtime and never stored in the script.
.NOTES
    Author : Marc Badou
    Lab    : Active Directory Attack & Defense Home Lab
#>

Import-Module ActiveDirectory

# Prompt for a password at runtime (never hard-coded)
$securePw = Read-Host "Enter a password for the lab users" -AsSecureString

# --- Organizational Units ---
foreach ($ou in "IT","HR","Sales") {
    New-ADOrganizationalUnit -Name $ou -Path "DC=marclab,DC=local" -ProtectedFromAccidentalDeletion $false -ErrorAction SilentlyContinue
}

# --- Security Groups (group -> OU) ---
$groups = @{ "IT-Staff" = "IT"; "HR-Staff" = "HR"; "Sales-Staff" = "Sales" }
foreach ($g in $groups.Keys) {
    New-ADGroup -Name $g -GroupScope Global -Path "OU=$($groups[$g]),DC=marclab,DC=local" -ErrorAction SilentlyContinue
}

# --- Users (SamAccountName, Full Name, OU, Group) ---
$users = @(
    @{ sam = "ejohnson"; name = "Emily Johnson"; ou = "IT";    group = "IT-Staff" }
    @{ sam = "lbrown";   name = "Liam Brown";    ou = "IT";    group = "IT-Staff" }
    @{ sam = "odavis";   name = "Olivia Davis";  ou = "HR";    group = "HR-Staff" }
    @{ sam = "nwilson";  name = "Noah Wilson";   ou = "HR";    group = "HR-Staff" }
    @{ sam = "amartin";  name = "Ava Martin";    ou = "Sales"; group = "Sales-Staff" }
    @{ sam = "lgarcia";  name = "Lucas Garcia";  ou = "Sales"; group = "Sales-Staff" }
    @{ sam = "mlopez";   name = "Mia Lopez";     ou = "Sales"; group = "Sales-Staff" }
)

foreach ($u in $users) {
    New-ADUser -Name $u.name -SamAccountName $u.sam -UserPrincipalName "$($u.sam)@marclab.local" -Path "OU=$($u.ou),DC=marclab,DC=local" -AccountPassword $securePw -Enabled $true -ChangePasswordAtLogon $false
    Add-ADGroupMember -Identity $u.group -Members $u.sam
}

# jsmith was created manually earlier; add him to IT-Staff
Add-ADGroupMember -Identity "IT-Staff" -Members "jsmith" -ErrorAction SilentlyContinue

Write-Host "Lab OUs, groups, and users created." -ForegroundColor Green
