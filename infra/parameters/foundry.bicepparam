using '../foundry/main.bicep'

param location = 'southeastasia'
param accountName = 'my-foundry-dev-01'

param tags = {
  environment: 'development'
  project: 'ai-platform'
  managedBy: 'bicep'
}