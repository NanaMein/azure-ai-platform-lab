using '../main.bicep'

var baseName = 'nana-mein-patatas'
var versionRelease = 'test-001'

param name = '${baseName}-${versionRelease}'
param rgLocation = 'southeastasia'
param aifLocation = 'eastus2'

param deployFoundry = true

param tags = {
  env: 'dev'
}