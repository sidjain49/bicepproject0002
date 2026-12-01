param location string
param vmName string
param vmSize string
param adminUsername string

@secure()
param adminPassword  string
param SubnetId string
param tags  object = {}

// network Interface 

resource nic 'Microsoft.Network/networkinterfaces@2024-05-01' = {
  name: '${vmName}-nic'
  location: location
  tags:tags
  properties: {
    ipConfigurations:[
     {
        name: 'ipconfig01'
        properties:{
        privateIPAllocationMethod: 'Dynamic'

        subnet:{
          id: SubnetId
        }
        }
      }
    ]
  }
}
//virtual machine 
  
resource vm 'Microsoft.Compute/virtualMachines@2024-11-01' = {
  name: vmName
  location: location
  tags: tags

  identity: {
    type: 'SystemAssigned'
  }

  properties: {

    hardwareProfile: {
      vmSize: vmSize
    }

    osProfile: {
      computerName: vmName
      adminUsername: adminUsername
      adminPassword: adminPassword

      windowsConfiguration: {
        provisionVMAgent: true
        enableAutomaticUpdates: true
      }
    }

    storageProfile: {

      imageReference: {
        publisher: 'MicrosoftWindowsServer'
        offer: 'WindowsServer'
        sku: '2022-datacenter-g2'
        version: 'latest'
      }

      osDisk: {
        name: '${vmName}-osdisk'
        createOption: 'FromImage'
        diskSizeGB: 128

        managedDisk: {
          storageAccountType: 'StandardSSD_LRS'
        }
      }
    }

    networkProfile: {
      networkInterfaces: [
        {
          id: nic.id
          properties: {
            primary: true
          }
        }
      ]
    }

    securityProfile: {
      securityType: 'TrustedLaunch'

      uefiSettings: {
        secureBootEnabled: true
        vTpmEnabled: true
      }
    }

    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
      }
    }

  } // Properties closed

} // VM resource closed

// Outputs

output vmId string = vm.id
output virtualMachineName string = vm.name
output nicId string = nic.id
