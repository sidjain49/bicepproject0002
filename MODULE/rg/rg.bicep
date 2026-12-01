targetScope = 'subscription'
@description('Resource Group name ')
param rgName string

@description('Azure Region')
 param location string

 resource rg 'Microsoft.Resources/resourceGroups@2025-03-01' = {
    name: rgName
    location: location

 }

 output resourceGroupName string = rgName
 output resurceGroupId string = rg.id
 
