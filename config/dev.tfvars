# Non-secret settings shared by local runs and the GitHub Actions workflows.
# Edit these for your environment and commit the file. Keep it free of secrets.
# The SQL admin values are not here: they come from the GitHub repository variables
# SQL_ENTRA_ADMIN_LOGIN and SQL_ENTRA_ADMIN_OBJECT_ID (and from terraform.tfvars locally).
#
# Keep workload, environment, region and tags in step with your local terraform.tfvars.
# Different names mean Terraform plans to replace every resource.

workload       = "tflab"
environment    = "reh"
location       = "westus3"
location_short = "wus3"

resource_group_name = "rg-tflab-reh-wus3-001"

sql_region = { location = "centralus", location_short = "cus" }

vnet_address_space                = "10.79.0.0/24"
web_public_network_access_enabled = false

tags = {
  environment  = "lab"
  purpose      = "terraform-workshop-sandbox"
  owner        = "admin@MngEnv421485.onmicrosoft.com"
  delete-after = "2026-12-14"
  cost_center  = "ede-lab"
}
