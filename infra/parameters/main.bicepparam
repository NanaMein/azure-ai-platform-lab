using '../main.bicep'

param baseName = 'nana-mein-patatas'
param versionRelease = 'test-001'

param rgLocation = 'southeastasia'
param aifLocation = 'eastus2'

param tags = {
  env: 'dev'
}