using '../main.bicep'

param baseName = 'nana-mein-patatas'
param versionRelease = 'test-001'

param aifName = 'aif-${baseName}-${versionRelease}'
param rgName = 'rg-${baseName}-${versionRelease}'

param rgLocation = 'southeastasia'
param aifLocation = 'eastus2'