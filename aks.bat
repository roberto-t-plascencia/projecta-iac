# Create a resource group
az group create --name alphahub-rg-w2-dev --location westus2

# register container registry namespace
az provider register --namespace Microsoft.ContainerRegistry

# Create a container registry
az acr create --resource-group alphahub-rg-w2-dev --name alphahub-container-registry --sku Basic

# Create an AKS cluster
az aks create -resource-group alphahub-rg-w2-dev --name alphahub-aks-w2-dev --node-count 1 --generate-ssh-keys

# Connect to the cluster
az aks get-credentials --resource-group alphahub-rg-w2-dev --name alphahub-aks-w2-dev

# Create acr (--name must be unique)
az acr create --resource-group alphahub-rg-w2-dev --name alphahubacr --sku Basic

# register key vault namespace
az provider register --namespace Microsoft.KeyVault

# Create Vault
az keyvault create --resource-group alphahub-rg-w2-dev --name alphahub-kv-w2-dev

# register key vault namespace
az provider register --namespace Microsoft.DevOpsInfrastructure