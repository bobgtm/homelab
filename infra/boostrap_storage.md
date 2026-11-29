$sa = "stbarrelbooktfbvvxop"

az group create -n rg-barrelbook-tfstate -l eastus --tags project=barrelbook purpose=tfstate

az storage account create -n $sa -g rg-barrelbook-tfstate -l eastus --sku Standard_LRS --kind StorageV2 --min-tls-version TLS1_2 --allow-blob-public-access false --allow-shared-key-access false

az storage account blob-service-properties update -n $sa -g rg-barrelbook-tfstate --enable-versioning true --enable-delete-retention true --delete-retention-days 14

### Grant data-plane access
$me = az ad signed-in-user show --query id -o tsv

$scope = az storage account show -n $sa -g rg-barrelbook-tfstate --query id -o tsv

az role assignment create --assignee-object-id $me --assignee-principal-type User --role "Storage Blob Data Contributor" --scope $scope

az storage container create -n tfstate --account-name $sa --auth-mode login
