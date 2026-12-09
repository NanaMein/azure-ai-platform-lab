targetScope = 'subscription'

param baseName string
param versionRelease string

param aifLocation string
param rgLocation string

param tags object = {}

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-${baseName}-${versionRelease}'
  location: rgLocation
  tags: tags
}


module foundry './modules/foundry/main.bicep' = {
  name: 'deploy-foundry-${baseName}'
  scope: rg
  params: {
    aifName: 'aif-${baseName}-${versionRelease}'
    aifLocation: aifLocation
    tags: tags
  }
}

output foundryEndpoint string = foundry.outputs.foundryEndpoint