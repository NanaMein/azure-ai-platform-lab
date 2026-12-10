targetScope = 'subscription'

param name string
param aifLocation string
param rgLocation string

param tags object = {}

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-${name}'
  location: rgLocation
  tags: tags
}

param deployFoundry bool = false
module foundry './modules/foundry/main.bicep' = if (deployFoundry) {
  name: 'deploy-foundry-${name}'
  scope: rg
  params: {
    name: name
    location: aifLocation
    tags: tags
  }
}

output foundryEndpoint string = foundry.outputs.foundryEndpoint