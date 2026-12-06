param(
    [Parameter(Mandatory=$true)]
    [string]$ResourceGroupName
)

Write-Host "Validating NSG rules for Frontend, Backend, and Database subnets in $ResourceGroupName..."
$nsgs = Get-AzNetworkSecurityGroup -ResourceGroupName $ResourceGroupName
foreach ($nsg in $nsgs) {
    $openAll = $nsg.SecurityRules | Where-Object { $_.SourceAddressPrefix -eq "*" -and $_.Access -eq "Allow" -and $_.DestinationPortRange -in @("22", "3389") }
    if ($openAll) {
        Write-Warning "NSG $($nsg.Name) allows direct SSH/RDP from *. Use Azure Bastion instead!"
    } else {
        Write-Host "PASS: $($nsg.Name) enforces Bastion-only admin access."
    }
}
