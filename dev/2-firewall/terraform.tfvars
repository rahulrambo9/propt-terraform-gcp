region = "us-central1"
project_id = "proptuity-webapp-dev"
network_name = "proptuity-vpc-dev"
firewall_rules = [
  {
    name        = "allow-ssh"
    direction   = "INGRESS"
    ranges      = ["0.0.0.0/0"]
    allow = [
      { protocol = "tcp", ports = ["22"] }
    ]
    target_tags = ["public"]
  },
  {
    name        = "allow-jenkins"
    direction   = "INGRESS"
    ranges      = ["10.10.1.0/24", "152.56.19.77/32", "103.21.244.0/22",
"103.22.200.0/22",
"103.31.4.0/22",
"104.16.0.0/13",
"104.24.0.0/14",
"108.162.192.0/18",
"131.0.72.0/22",
"141.101.64.0/18",
"162.158.0.0/15",
"172.64.0.0/13",
"173.245.48.0/20",
"188.114.96.0/20",
"190.93.240.0/20",
"197.234.240.0/22",
"198.41.128.0/17",
"2400:cb00::/32",
"2606:4700::/32",
"2803:f800::/32",
"2405:b500::/32",
"2405:8100::/32",
"2a06:98c0::/29",
"2c0f:f248::/32"
]
    allow = [
      { protocol = "tcp", ports = ["8080", "443"] }
    ]
    target_tags = ["jenkins"]
  },
  {
  name        = "allow-ssh-to-jenkins"
  direction   = "INGRESS"
  ranges      = ["0.0.0.0/0"]
  allow = [
    { protocol = "tcp", ports = ["22"] }
  ]
  target_tags = ["jenkins"]
  },
  {
    name        = "allow-gke-master-to-node"
    direction   = "INGRESS"
    ranges      = ["35.191.0.0/16", "130.211.0.0/22"] # Google control plane IPs
    allow = [
      { protocol = "tcp", ports = ["10250", "443"] },
      { protocol = "udp", ports = ["10255"] }
    ]
    target_tags = ["gke-node"]
  },
  {
    name        = "allow-gke-nodeport"
    direction   = "INGRESS"
    ranges      = ["0.0.0.0/0"]
    allow = [
      { protocol = "tcp", ports = ["30000-32767"] }
    ]
    target_tags = ["gke-node"]
  }
]

