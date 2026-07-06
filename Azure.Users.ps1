
$tenantId = "08c143ff-3e8b-4838-9e4e-0287e1dc"
$baseDirectory = (Get-Location).Path
$timeStamp = Get-Date -Format yyyyMMdd-HHmms

$result = @()

# Login to Azure
Connect-AzAccount -TenantId $tenantId

# Get subscriptions
$subscriptions = Get-MgUser -TenantId $tenantId

# Login Azure AD
Connect-AzureAD

# Get guests
$users = Get-AzureADUser -All $true | Where-Object {
    $_.UserPrincipalName -like "_grabx.ch#EXT#@profondvorsorgeeinrichtung.onmicrosoft.com"
}

foreach ($user in $users) {
    Write-Host "$($user.DisplayName) - $($user.UserPrincipalName)"
}

 
foreach($sub in $subscriptions)
{
    Write-Host $sub.Name
    $result += $sub.Name
 
    $directoryName = Join-path -Path $outputDirectory -ChildPath $sub.Name.Replace(' ','')
    New-Item -Path $directoryName -ItemType directory -Force
 
    Set-AzContext -Subscription $sub.Id
 
    #Get all Resource Groups
    $resourceGroupNames = Get-AzResourceGroup | Select-Object ResourceGroupName | Where-Object  {$_.ResourceGroupName -ne $resourceGroupNameExcludeList}
   
    foreach($rg in $resourceGroupNames)
    {
        $result += $("  " + $rg.ResourceGroupName)
        Write-Host $("  " + $rg.ResourceGroupName)
 
        $exportPath = Join-Path -Path $directoryName -ChildPath $rg.ResourceGroupName
        Export-AzResourceGroup -ResourceGroupName $rg.ResourceGroupName -SkipAllParameterization -Force -Path $exportPath
 
    }
}
 
$result 
#################################
Azure AD Guests 
################################# 
# ===== Azure AD Guests (separater Block) =====

Import-Module Microsoft.Graph.Authentication
Connect-MgGraph -Scopes "User.Read.All"

Write-Host "===== Guest Users ====="

Get-MgUser -All -Filter "userType eq 'Guest'" |
Where-Object {
    $_.UserPrincipalName -like "_grabx.ch#EXT#@profondvorsorgeeinrichtung.onmicrosoft.com"
} |
Select-Object DisplayName, UserPrincipalName 

####### LOGIN ########
Login-AzAccount

$subscriptionName = "prof-lz-general"
Set-AzContext -Subscription $subscriptionName

# ===== RBAC Assignments suchen =====
Write-Host "===== RBAC Assignments ====="

$guests = Get-MgUser -All -Filter "userType eq 'Guest'" |
Where-Object {
    $_.UserPrincipalName -like "*#EXT#@djvorsorgeeinrichtung.onmicrosoft.com"
}

foreach ($guest in $guests) {

    $assignments = Get-AzRoleAssignment -ObjectId $guest.Id

    if ($assignments) {
        Write-Host "--- $($guest.DisplayName) ---"

        $assignments | Select-Object `
            DisplayName,
            RoleDefinitionName,
            Scope
    }
}

