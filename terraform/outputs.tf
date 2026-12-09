output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "storage_account_name" {
  value = azurerm_storage_account.storage.name
}

output "raw_container_name" {
  value = azurerm_storage_container.raw.name
}

output "sql_server_fqdn" {
  value = azurerm_mssql_server.sql_server.fully_qualified_domain_name
}

output "sql_database_name" {
  value = azurerm_mssql_database.db.name
}

output "data_factory_name" {
  value = azurerm_data_factory.adf.name
}

output "csv_uploaded" {
  value = keys(azurerm_storage_blob.csv_files)
}

output "total_csv_uploaded" {
  value = length(azurerm_storage_blob.csv_files)
}