targetScope = 'subscription'

param rgName string
param location string
param vnetName string
param addressSpace array
param subnetName string
param addressPrefix string
param vmSize string
param adminUsername string
param vmName string

@secure()
param adminPassword string
param tags object


module rgdetails '../../MODULE/rg/rg.bicep' = {
  name: 'rg-deployment'
  params: {
    rgName: rgName
    location: location
  }
}


module vnetdetails '../../MODULE/vnet.bicep/vnet.bicep' = {
  name: 'vnet-deployment'
  scope: resourceGroup(rgName)
  params: {
   VnetName: vnetName
  location: location
 addressSpace: addressSpace 

}
dependsOn: [
  rgdetails
]
}

module subnetdetails '../../MODULE/snet.bicep/subnet.bicep' = {
  name: 'subnet-deployment'
  scope: resourceGroup(rgName)
  params: {
    vnetName: vnetName
    subnetName: subnetName
    addressPrefix: addressPrefix
  }
  dependsOn: [
    vnetdetails
  ]
}

// Existing Vnet 

// Existing VNet
resource vnet 'Microsoft.Network/virtualNetworks@2026-01-01' existing = {
  name: vnetName
  scope: resourceGroup(rgName)
}

// Existing Subnet
resource subnet 'Microsoft.Network/virtualNetworks/subnets@2024-05-01' existing = {
  name: subnetName
  parent: vnet
}

// calling VM Module

module vmdetails '../../MODULE/vm.bicep/vm.bicep'= {
  name: 'vm-deployment'
   scope: resourceGroup(rgName)
  params: {

    location:location
    vmName: vmName
    vmSize:vmSize  
    adminUsername:adminUsername
    adminPassword:adminPassword
    SubnetId: subnet.id
    tags: tags

  }
  dependsOn: [
    subnetdetails
  ]
}
output vmId string = vmdetails.outputs.vmId
