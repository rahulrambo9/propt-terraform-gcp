module "network" {
  source  = "terraform-google-modules/network/google"
  version = "11.1.1"

  project_id              = var.project_id
  network_name            = var.network_name != "" ? var.network_name : "proptuity-vpc-${var.env}"
  routing_mode            = "REGIONAL"
  auto_create_subnetworks = var.auto_create_subnetworks

  subnets = [
    for subnet in var.subnets : {
      subnet_name              = "${subnet.name}-${subnet.region}"
      subnet_ip                = subnet.cidr
      subnet_region            = subnet.region
      description              = lookup(subnet, "description", null)
      private_ip_google_access = lookup(subnet, "is_private", false)
      secondary_ip_range_names = [
        for sr in (lookup(subnet, "secondary_ranges", null) != null ? lookup(subnet, "secondary_ranges", []) : []) : sr.range_name
      ]
    }
  ]

  secondary_ranges = {
    for subnet in var.subnets :
    "${subnet.name}-${subnet.region}" => [
      for sr in (lookup(subnet, "secondary_ranges", null) != null ? lookup(subnet, "secondary_ranges", []) : []) : {
        range_name    = sr.range_name
        ip_cidr_range = sr.ip_cidr_range
      }
    ]
    if subnet.secondary_ranges != null && length(subnet.secondary_ranges) > 0
  }


routes = [
  {
    name              = "propt-default-route-${var.env}"
    description       = "Route to internet"
    destination_range = "0.0.0.0/0"
    next_hop_internet = true
    tags              = "public"     # ✅ FIX: string not list
  }
]

}


# Create Cloud Router for NAT
resource "google_compute_router" "nat_router" {
  name    = "propt-nat-router-${var.env}"
  network = module.network.network_self_link
  region  = var.region
  project = var.project_id
}

# Create Cloud NAT for private subnet
resource "google_compute_router_nat" "nat_gw" {
  name                                = "propt-nat-gateway-${var.env}"
  router                              = google_compute_router.nat_router.name
  region                              = var.region
  project                             = var.project_id
  nat_ip_allocate_option              = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

  depends_on = [module.network] # Avoid error Error creating RouterNat: googleapi: Error 400: Invalid value for fieldprivate-subnet-dev-us-central1 not in ready state., invalid

  subnetwork {
    name                    = "${var.subnets[1].name}-${var.region}"
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  log_config {
    enable = true
    filter = "ALL"
  }
}
