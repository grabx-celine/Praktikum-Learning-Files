

$tentantID = "08c143ff-3e8b-4838-9e4e-0287e1dc"
$resourceGroupNameExcludeList = "NetworkWatcherRG"
$baseDirectory = (get-location).Path
$timeStamp = Get-Date -Format yyyyMMdd-HHmmss
$directoryNameWithTimestamp = $timeStamp + "_ARMExport"
$outputDirectory = Join-Path -Path $baseDirectory -ChildPath $directoryNameWithTimestamp
$result = @()
 
#Login to Azure Account
Login-AzAccount -Tenant $tenantId
 
#Get All Subscriptions
$subscriptions = Get-AzSubscription -TenantId $tenantId 
Connect-AzureAD 
$users = Get-AzureADUser -All $true | Where-Object ä 
$_.UserPrincipalName -like "_grabx.ch#EXT#@profondvorsorgeeinrichtung.onmicrosoft.com" 
foreach ($user in $users) {
    Write-Host "$($user.DisplayName) - $user.UserPrincipalname)"
 }
 
foreach($sub in $subscriptions)
{
    Write-Host $sub.Name
    $result += $sub.Name
 
    $directoryName = Join-path -Path $outputDirectory -ChildPath $sub.Name.Replace(' ','')
    New-Item -Path $directoryName -ItemType directory -Force
 
    Set-AzContext -Subscription $sub.Id
 
    #Get all Resource Groups
    $resourceGroupNames = Get-AzResourceGroup | Select-Object ResourceGroupName | where {$_.ResourceGroupName -ne $resourceGroupNameExcludeList}
   
    foreach($rg in $resourceGroupNames)
    {
        $result += $("  " + $rg.ResourceGroupName)
        Write-Host $("  " + $rg.ResourceGroupName)
 
        $exportPath = Join-Path -Path $directoryName -ChildPath $rg.ResourceGroupName
        Export-AzResourceGroup -ResourceGroupName $rg.ResourceGroupName -SkipAllParameterization -Force -Path $exportPath
 
    }
}
 
$result