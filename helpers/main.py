import os
from pathlib import Path
from textwrap import dedent
from dotenv import load_dotenv

BASE_PATH = Path(__file__).parent
ENV_PATH = BASE_PATH / ".env"
OUTPUT_MD = BASE_PATH / "output.md"

load_dotenv(ENV_PATH, override=False)

STACK_NAME: str | None = os.getenv("STACK_NAME")
STACK_LOCATION: str = os.getenv("STACK_LOCATION", "eastus")
TEMPLATE_FILE : str = os.getenv("TEMPLATE_FILE", "infra/main.bicep")
PARAMETERS: str = os.getenv("PARAMETERS", "infra/parameters/main.bicepparam")

FULL_AZ_STACK_TEMPLATE = dedent(f"""
1. Preview Changes (What-If)

Review the expected infrastructure changes before applying them.

```powershell
$stackName = "{STACK_NAME}"
$subId = az account show --query id -o tsv
$stackId = "/subscriptions/$subId/providers/Microsoft.Resources/deploymentStacks/$stackName"

az stack-whatif sub create `
    --name '{STACK_NAME}-whatif' `
    --stack-id $stackId `
    --location {STACK_LOCATION} `
    --template-file {TEMPLATE_FILE} `
    --parameters {PARAMETERS} `
    --action-on-unmanage deleteAll `
    --deny-settings-mode none `
    --retention-interval PT1H
```

2. Apply Infrastructure

After reviewing the What-If results, create or update the deployment stack.

```powershell
az stack sub create `
    --name {STACK_NAME} `
    --location {STACK_LOCATION} `
    --template-file {TEMPLATE_FILE} `
    --parameters {PARAMETERS} `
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
    --query "{{name:name, provisioningState:provisioningState, id:id}}" `
    -o yaml
```
"""
)



def main() -> None:
    OUTPUT_MD.write_text(FULL_AZ_STACK_TEMPLATE, encoding="utf-8")
    print(f"Wrote {OUTPUT_MD.resolve()}")

if __name__ == "__main__":
    main()
