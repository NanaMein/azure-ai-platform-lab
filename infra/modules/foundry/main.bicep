targetScope = 'resourceGroup'

param aifName string
param aifLocation string
param aifNameProject string = '${aifName}-project'
param tags object = {}

resource foundry 'Microsoft.CognitiveServices/accounts@2026-07-01' = {
  name: aifName
  location: aifLocation
  sku: {
    name: 'S0'
  }
  kind: 'AIServices'
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    apiProperties: {}
    customSubDomainName: aifName
    networkAcls: {
      defaultAction: 'Allow'
      virtualNetworkRules: []
      ipRules: []
    }
    allowProjectManagement: true
    defaultProject: aifNameProject
    associatedProjects: [
      aifNameProject
    ]
    publicNetworkAccess: 'Enabled'
    storedCompletionsDisabled: false
  }
  tags: tags
}

output foundryResourceId string = foundry.id
output foundryEndpoint string = foundry.properties.endpoint