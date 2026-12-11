
1. Preview Changes (What-If)

Review the expected infrastructure changes before applying them.

```powershell
$stackName = "example-stack-name-02"
$subId = az account show --query id -o tsv
$stackId = "/subscriptions/$subId/providers/Microsoft.Resources/deploymentStacks/$stackName"

az stack-whatif sub create `
    --name 'example-stack-name-02-whatif' `
    --stack-id $stackId `
    --location eastus `
    --template-file infra/main.bicep `
    --parameters infra/parameters/main.bicepparam `
    --action-on-unmanage deleteAll `
    --deny-settings-mode none `
    --retention-interval PT1H
```

2. Apply Infrastructure

After reviewing the What-If results, create or update the deployment stack.

```powershell
az stack sub create `
    --name example-stack-name-02 `
    --location eastus `
    --template-file infra/main.bicep `
    --parameters infra/parameters/main.bicepparam `
    --action-on-unmanage deleteAll `
    --deny-settings-mode none `
    --yes
```
3. Manage the Stack

The deployment stack tracks the resources managed by the deployment.

Useful commands:

```powershell
# List deployment stacks
az stack sub list -o table

# Show stack details
az stack sub show --name stack-name-001 -o table

# Delete the deployment stack
az stack sub delete --name stack-name-001 --yes
```
*Note: deleteResources* controls what happens to resources when they are unmanaged by the stack. It does not mean that deleting the stack always deletes every resource. Understand the stack's unmanage behavior before deleting production infrastructure.


4. Important: Don't immediately rerun the deployment
Your request might have reached Azure before the connection was interrupted.

First, check whether the deployment stack was created.

Check the stack:
```powershell
az stack sub show `
    --name example-stack-name-01 `
    --query "{name:name, provisioningState:provisioningState, id:id}" `
    -o yaml
