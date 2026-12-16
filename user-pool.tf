data "ns_connection" "user-pool" {
  name     = "user-pool"
  contract = "datastore/aws/cognito"
}

locals {
  user_pool_id                = data.ns_connection.user-pool.outputs.user_pool_id
  client_id                   = data.ns_connection.user-pool.outputs.client_id
  identity_pool_id            = data.ns_connection.user-pool.outputs.identity_pool_id
  client_secret_secret_id     = try(data.ns_connection.user-pool.outputs.client_secret_secret_id, "")
  access_key_id_secret_id     = try(data.ns_connection.user-pool.outputs.access_key_id_secret_id, "")
  secret_access_key_secret_id = try(data.ns_connection.user-pool.outputs.secret_access_key_secret_id, "")
  access_role_arn             = try(data.ns_connection.user-pool.outputs.access_role_arn, "")
}

data "aws_secretsmanager_secret_version" "client_secret" {
  count     = length(local.client_secret_secret_id) > 0 ? 1 : 0
  secret_id = local.client_secret_secret_id
}

data "aws_secretsmanager_secret_version" "access_key_id" {
  count     = length(local.access_key_id_secret_id) > 0 ? 1 : 0
  secret_id = local.access_key_id_secret_id
}

data "aws_secretsmanager_secret_version" "secret_access_key" {
  count     = length(local.secret_access_key_secret_id) > 0 ? 1 : 0
  secret_id = local.secret_access_key_secret_id
}
