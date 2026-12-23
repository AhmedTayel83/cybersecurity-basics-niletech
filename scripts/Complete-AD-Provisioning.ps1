# NileTech Solutions - complete the Active Directory provisioning to the full 65-employee model.
# Run as Domain Admin on DC01 (niletech.local). Review before running; take a VM snapshot first.
# Creates: renamed Sales OU, All-Employees/Managers groups, Computers OUs,
# the remaining fictional employee accounts (65 total), and least-privilege department shares.
# Temporary passwords are generated per user, written ONLY to the console output file
# below for hand-off, and every account must change password at next logon.
# Delete the output file after hand-off. Never commit it to documentation.

Import-Module ActiveDirectory
$domain = 'DC=niletech,DC=local'

# 1) Fix the OU name typo (Sales_Markting -> Sales_Marketing)
$old = Get-ADOrganizationalUnit -Filter "Name -eq 'Sales_Markting'" -ErrorAction SilentlyContinue
if ($old) { Rename-ADObject -Identity $old.DistinguishedName -NewName 'Sales_Marketing' }

# 2) Company-wide groups + computer OUs
foreach ($g in 'GRP_AllEmployees','GRP_Managers') {
    if (-not (Get-ADGroup -Filter "Name -eq '$g'" -ErrorAction SilentlyContinue)) {
        New-ADGroup -Name $g -GroupScope Global -GroupCategory Security -Path $domain
    }
}
foreach ($ou in 'Workstations','Servers') {
    if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$ou'" -ErrorAction SilentlyContinue)) {
        New-ADOrganizationalUnit -Name $ou -Path $domain
    }
}

# 3) Provision fictional employees up to each department headcount (65 total)
$departments = [ordered]@{
    Top_Management = 5; IT = 12; Finance = 8; HR = 6
    Sales_Marketing = 15; Customer_Services = 10; Operations = 9
}
$groupOf = @{
    Top_Management='GRP_TopManagement'; IT='GRP_IT'; Finance='GRP_Finance'; HR='GRP_HR'
    Sales_Marketing='GRP_SalesMarketing'; Customer_Services='GRP_CustomerService'; Operations='GRP_Operations'
}
$first = 'Ahmed','Mona','Omar','Sara','Karim','Nour','Youssef','Heba','Tarek','Dina','Hany','Mai','Khaled','Nadia','Amr','Laila','Sherif','Rania','Mostafa','Farida'
$last  = 'Hassan','Ali','Mahmoud','Ibrahim','Fathy','Samir','Adel','Nabil','Zakaria','Kamal','Mansour','Salah','Tarek','Osman','Farouk','Nasser','Aziz','Rashid','Hamdy','Salem'
$creds = @()
foreach ($dept in $departments.Keys) {
    $ouPath = "OU=$dept,$domain"
    $existing = @(Get-ADUser -SearchBase $ouPath -Filter *).Count
    for ($i = $existing + 1; $i -le $departments[$dept]; $i++) {
        $fn = $first[($i * 7 + $dept.Length) % $first.Count]
        $ln = $last[($i * 11 + $dept.Length) % $last.Count]
        $sam = ('{0}.{1}{2}' -f $fn, $ln, $i).ToLower()
        if (Get-ADUser -Filter "SamAccountName -eq '$sam'" -ErrorAction SilentlyContinue) { continue }
        $temp = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 14 | ForEach-Object { [char]$_ }) + '!9'
        New-ADUser -Name "$fn $ln" -SamAccountName $sam -UserPrincipalName "$sam@niletech.local" `
            -Path $ouPath -AccountPassword (ConvertTo-SecureString $temp -AsPlainText -Force) `
            -Enabled $true -ChangePasswordAtLogon $true -Department $dept
        Add-ADGroupMember -Identity $groupOf[$dept] -Members $sam
        Add-ADGroupMember -Identity 'GRP_AllEmployees' -Members $sam
        $creds += [pscustomobject]@{ User = $sam; Department = $dept; TemporaryPassword = $temp }
    }
}
$creds | Export-Csv "$env:USERPROFILE\Desktop\temp-credentials-DELETE-AFTER-HANDOFF.csv" -NoTypeInformation

# 4) Least-privilege department shares on the file server (run where C:\Shares lives)
$shares = @{
    Finance = 'GRP_Finance'; HR = 'GRP_HR'; Contracts = 'GRP_TopManagement'
    Sales = 'GRP_SalesMarketing'; Operations = 'GRP_Operations'
}
foreach ($name in $shares.Keys) {
    $path = "C:\Shares\$name"
    New-Item -ItemType Directory -Force -Path $path | Out-Null
    if (-not (Get-SmbShare -Name $name -ErrorAction SilentlyContinue)) {
        New-SmbShare -Name $name -Path $path -ChangeAccess "NILETECH\$($shares[$name])" -FullAccess 'NILETECH\Domain Admins'
    }
    $acl = Get-Acl $path
    $acl.SetAccessRuleProtection($true, $false)
    $acl.Access | ForEach-Object { [void]$acl.RemoveAccessRule($_) }
    $acl.AddAccessRule((New-Object System.Security.AccessControl.FileSystemAccessRule(
        "NILETECH\$($shares[$name])", 'Modify', 'ContainerInherit,ObjectInherit', 'None', 'Allow')))
    $acl.AddAccessRule((New-Object System.Security.AccessControl.FileSystemAccessRule(
        'NILETECH\Domain Admins', 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow')))
    Set-Acl -Path $path -AclObject $acl
}
Write-Host 'Done. Verify counts per OU, rename evidence screenshots, then delete the temp credentials CSV.'
