param location string
param sqlServerName string
param sqlDatabaseName string
param adminUsername string = 'sqladminuser'
@secure()
param adminPassword string

var uniqueSqlServername = toLower('${sqlServerName}-${uniqueString(resourceGroup().id)}')
var uniqueSqlDatabasename = toLower('${sqlDatabaseName}-${uniqueString(resourceGroup().id)}')

resource sqlServer 'Microsoft.Sql/servers@2023-08-01' = {
  name: uniqueSqlServername
  location: location
  properties: {
    administratorLogin: adminUsername
    administratorLoginPassword: adminPassword
    version: '12.0'
  }
}

resource sqlServerDatabase 'Microsoft.Sql/servers/databases@2023-08-01' = {
  parent: sqlServer
  name: uniqueSqlDatabasename
  location: location

  properties: {
    collation: 'SQL_Latin1_General_CP1_CI_AS'
    maxSizeBytes: 1073741824
  }
}

output sqlConnectionString string = 'Server=tcp:${sqlServer.properties.fullyQualifiedDomainName},1433;Initial Catalog=${uniqueSqlDatabasename};Persist Security Info=False;User ID=${adminUsername};Password=${adminPassword};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'
output sqlServerFqdn string = sqlServer.properties.fullyQualifiedDomainName
output sqlDatabaseName string = uniqueSqlDatabasename
