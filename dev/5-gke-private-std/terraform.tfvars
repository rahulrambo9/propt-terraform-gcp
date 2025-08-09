project_id             = "proptuity-webapp-dev"
env                    = "dev"
region                 = "us-central1"
zones                  = ["us-central1-a"]
network_name           = "proptuity-vpc-dev"
subnet_name            = "private-subnet-dev-us-central1"
service_account_name   = "jenkins-gke-sa"  # not full email
nodepool_name          = "proptuity-gke-nodepool"
node_machine_type      = "e2-standard-4"
master_authorized_networks = [
  {
    cidr_block   = "152.59.44.140/32"
    display_name = "Rahul Windows PC"
  },
  {
    cidr_block   = "198.51.100.10/32"
    display_name = "Teammate Office"
  }
]
