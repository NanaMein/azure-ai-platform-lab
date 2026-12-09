targetScope = 'resourceGroup'


param name string
param location string
param tags object = {}


var aifProjectName string = '${name}-project'

resource foundry 'Microsoft.CognitiveServices/accounts@2026-07-01' = {
  name: name
  location: location
  sku: {
    name: 'S0'
  }
  kind: 'AIServices'
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    apiProperties: {}
    customSubDomainName: name
    networkAcls: {
      defaultAction: 'Allow'
      virtualNetworkRules: []
      ipRules: []
    }
    allowProjectManagement: true
    defaultProject: aifProjectName
    associatedProjects: [
      aifProjectName
    ]
    publicNetworkAccess: 'Enabled'
    storedCompletionsDisabled: false
  }
  tags: tags
}

output foundryResourceId string = foundry.id
output foundryEndpoint string = foundry.properties.endpoint