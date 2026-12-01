using './main.bicep'

param rgName = 'rg-bicep-dev'
param location = 'eastus'
param vnetName = 'vnet-dev-01'
param subnetName = 'subnet01'
param addressPrefix = '10.0.1.0/24'
param vmName = 'vm-dev-01'
param vmSize = 'Standard_D2s_v4'
param adminUsername = 'azureadmin'
param adminPassword = 'abcd@12345678'
param tags = {
  Enviorment: 'DEV'
  Project: 'CloudInfrastructure'
  Mangedby: 'Bicep'
  Department: 'IT' 
}

param addressSpace = [
  '10.0.0.0/16'
]


