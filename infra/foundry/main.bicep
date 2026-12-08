targetScope = 'resourceGroup'

@description('Azure region for the Foudry Account')
param location string = resourceGroup().location

@description('Name of the Foundry Account')
param accountName string 

@description('Tags assigned to the Foundry Account')
param tags object = {}

resource foundry 'Microsoft.CognitiveServices/accounts@2025-06-01' = {
  name: accountName
  location: location
  kind: 'AIServices'
  sku: {
    name:'S0'
  }
  properties: {
    allowProjectManagement: true
    customSubDomainName: accountName
  }
  tags: tags
}

output foundryResourceId string = foundry.id
output foundryEndpoint string = foundry.properties.endpoint