
# Login to Azure
az login

# Variables
$RG = "state-rg"
$Location = "centralindia"
$Storage = "statestorage0001"
$Container = "state-file001"

# Create Resource Group
az group create `
    --name $RG `
    --location $Location

# Create Storage Account
az storage account create `
    --name $Storage `
    --resource-group $RG `
    --location $Location `
    --sku Standard_LRS `
    --kind StorageV2

# Create Blob Container
az storage container create `
    --name $Container `
    --account-name $Storage `
    --auth-mode login

Write-Host "Azure Storage Container Created Successfully!"
