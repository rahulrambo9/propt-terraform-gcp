
module "gke" {
  source  = "terraform-google-modules/kubernetes-engine/google//modules/private-cluster"
  version = "~> 37.0"

  project_id                 = var.project_id
  name                       = "proptuity-gke-${var.env}"
  region                     = var.region
  zones                      = var.zones
  network                    = data.google_compute_network.vpc.name
  subnetwork                 = data.google_compute_subnetwork.subnet.name


  ip_range_pods              = "gke-pod-range"
  ip_range_services          = "gke-svc-range"
  create_service_account     = false
  service_account            = data.google_service_account.jenkins_gke_sa.email
  enable_private_nodes       = true
  master_ipv4_cidr_block     = "172.16.100.16/28"
  enable_private_endpoint    = false
  master_authorized_networks = var.master_authorized_networks

  enable_vertical_pod_autoscaling = true
  enable_shielded_nodes      = true
  enable_binary_authorization = false

  remove_default_node_pool   = true
  initial_node_count         = 1
  deletion_protection        = false
  release_channel            = "REGULAR"
  network_policy             = false
 

  node_pools = [
    {
      name               = "proptuity-gke-${var.env}-node"
      machine_type       = var.node_machine_type
      min_count          = 1
      max_count          = 2
      disk_size_gb       = 100
      disk_type          = "pd-standard"
      auto_upgrade       = true
      auto_repair        = true
      image_type         = "COS_CONTAINERD"
      service_account    = data.google_service_account.jenkins_gke_sa.email
      logging_variant    = "MAX_THROUGHPUT"
    }
  ]

  node_pools_oauth_scopes = {
    all = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }

  node_pools_labels = {
    all = {
      env = var.env
    }
  }

node_pools_tags = {
  all = ["gke-node"]
}
}
