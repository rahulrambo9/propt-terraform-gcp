# 🔄 Pull remote state from network
data "terraform_remote_state" "network" {
  backend = "gcs"
  config = {
    bucket = "proptuity-terraform-state"
    prefix = "dev/network"
  }
}

module "firewall_rules" {
  source = "terraform-google-modules/network/google//modules/firewall-rules"
  version = "11.1.1"

  project_id   = var.project_id
  network_name = data.terraform_remote_state.network.outputs.vpc_name  # ✅ Injected
  rules        = var.firewall_rules
}





# --------------------------------------------------------------------------------
# Data Source: Remote Network State
#
# Purpose:
#   - Retrieve network infrastructure information (e.g., VPC name) from remote Terraform state stored in a GCS bucket.
#
# Reasoning:
#   - Enables reuse of existing network details without redefinition.
#   - Promotes modularity and reduces risk of inconsistencies or manual errors.
#
# Resource Impact:
#   - Read-only operation; does NOT create, update, or delete resources.
# --------------------------------------------------------------------------------

data "terraform_remote_state" "network" {
  backend = "gcs"
  config = {
    bucket = "proptuity-terraform-state"
    prefix = "dev/network"
  }
}



# --------------------------------------------------------------------------------
# Module: Firewall Rules
# Purpose:  - Apply firewall security rules to the specified VPC network based on the retrieved network information.
# Reasoning: - Centralizes firewall configuration for easier management.
# Resource Impact:  Creates or updates a number of firewall rule resources, depending on `var.firewall_rules`.
# --------------------------------------------------------------------------------

module "firewall_rules" {
  source  = "terraform-google-modules/network/google//modules/firewall-rules"
  version = "11.1.1"

  project_id   = var.project_id
  network_name = data.terraform_remote_state.network.outputs.vpc_name
  rules        = var.firewall_rules
}
