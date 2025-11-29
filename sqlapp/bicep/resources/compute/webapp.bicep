param location string = resourceGroup().location
@maxLength(60)
param appServicePlanName string
@maxLength(60)
param webAppName string

param connectionString string

var unqiueAppServicePlanName = toLower('${appServicePlanName}-${uniqueString(resourceGroup().id)}')
var uniqueWebAppName = toLower('${webAppName}-${uniqueString(resourceGroup().id)}')

resource appServicePlan 'Microsoft.Web/serverfarms@2025-03-01' = {
  name: unqiueAppServicePlanName
  location: location
  sku: {
    name: 'B1' // Basic tier
    tier: 'Basic' // Explicit tier (recommended)
    capacity: 1
  }
}

resource webApplication 'Microsoft.Web/sites@2025-03-01' = {
  name: uniqueWebAppName
  location: location
  properties: {
    serverFarmId: appServicePlan.id
    siteConfig: {
      appSettings: [
        {
          name: 'SQLConnection'
          value: connectionString
        }
      ]
    }
  }
}

output webAppUrl string = webApplication.properties.defaultHostName
output webAppName string = uniqueWebAppName
