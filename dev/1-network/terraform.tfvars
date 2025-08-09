project_id = "proptuity-webapp-dev"
region     = "us-central1"
env        = "dev"
env_cidr   = 10
network_name = "proptuity-vpc-dev"
enable_private_google_access = true
auto_create_subnetworks = false


subnets = [
  {
    name        = "public-subnet-dev"
    cidr        = "10.10.1.0/24"
    region      = "us-central1"
    description = "Public subnet"
    is_private  = false
  },
  {
    name        = "private-subnet-dev"
    cidr        = "10.10.2.0/24"
    region      = "us-central1"
    description = "Private subnet"
    is_private  = true
    secondary_ranges = [
      {
        range_name    = "gke-pod-range"
        ip_cidr_range = "10.10.4.0/22"
      },
      {
        range_name    = "gke-svc-range"
        ip_cidr_range = "10.10.8.0/24"
      }
    ]
  }
]
