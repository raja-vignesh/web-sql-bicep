param location string
param webApp object
param sql object
@secure()
param dbpassword string

module SqlDb 'resources/db/sql.bicep' = {
  name: 'deploySqlDb'
  params: {
    location: location
    sqlServerName: sql.sqlServerName
    sqlDatabaseName: sql.sqlDbName
    adminUsername: sql.administratorLogin
    adminPassword: dbpassword
  }
}

module WebApp 'resources/compute/webapp.bicep' = {
  name: 'deployWebApp'
  params: {
    location: location
    appServicePlanName: webApp.appServicePlanName
    webAppName: webApp.webAppName
    connectionString: SqlDb.outputs.sqlConnectionString
  }
  dependsOn: [
    SqlDb
  ]
}

output webAppUrl string = WebApp.outputs.webAppUrl
output webAppName string = WebApp.outputs.webAppName
output sqlConnectionString string = SqlDb.outputs.sqlConnectionString
output sqlServerFqdn string = SqlDb.outputs.sqlServerFqdn
output sqlDatabaseName string = SqlDb.outputs.sqlDatabaseName
