param vnetName string
param subnetName string
param addressPrefix string

resource vnet 'Microsoft.Network/virtualNetworks@2024-05-01' existing = {
  name: vnetName
}

resource subnet 'Microsoft.Network/virtualNetworks/subnets@2026-03-01' ={
  name: subnetName
  parent: vnet
  
  properties: {
    addressPrefix: addressPrefix
  }
}
output subnetid string = subnet.id
output subnetName string = subnet.name

