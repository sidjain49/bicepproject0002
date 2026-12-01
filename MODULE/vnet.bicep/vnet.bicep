targetScope = 'resourceGroup'
@description('virtual Network Name')
param VnetName string

@description('Azure Region')
param location string

@description('Virtual Network Address Space')
param addressSpace array

resource vnet 'Microsoft.Network/virtualNetworks@2026-01-01'= {
  name: VnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: addressSpace
    }
  }
}

output vnetid string = vnet.id


