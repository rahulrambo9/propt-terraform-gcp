# main.tf

resource "google_compute_instance" "jenkins_vm" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone
  project      = var.project_id

  boot_disk {
    initialize_params {
      image = var.boot_disk_image
      size  = var.boot_disk_size
      type  = var.boot_disk_type
    }
  }

  attached_disk {
    source      = google_compute_disk.jenkins_data_disk.id
    device_name = "jenkins-data"
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    mkdir -p /mnt/jenkins
    mount -o discard,defaults /dev/disk/by-id/google-jenkins-data /mnt/jenkins
    echo '/dev/disk/by-id/google-jenkins-data /mnt/jenkins ext4 defaults 0 0' >> /etc/fstab

    # Install Jenkins
    apt-get update
    apt-get install -y openjdk-11-jdk
    curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io.key | tee \
      /usr/share/keyrings/jenkins-keyring.asc > /dev/null
    echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
      https://pkg.jenkins.io/debian-stable binary/ | tee \
      /etc/apt/sources.list.d/jenkins.list > /dev/null

    apt-get update
    apt-get install -y jenkins

    systemctl enable jenkins
    systemctl start jenkins
  EOT

  network_interface {
    subnetwork = var.subnetwork_self_link
    access_config {
      nat_ip = google_compute_address.jenkins_static_ip.address
    }
  }

  tags = var.network_tags
  service_account {
    email  = var.service_account_email
    scopes = ["cloud-platform"]
  }
}

resource "google_compute_address" "jenkins_static_ip" {
  name   = "jenkins-static-ip"
  region = var.region               # Or hardcode: "us-central1"
  project = var.project_id          # Or hardcode: "proptuity-webapp-dev"
}

resource "google_compute_disk" "jenkins_data_disk" {
  name  = "jenkins-data"
  type  = var.data_disk_type
  zone  = var.zone
  size  = var.data_disk_size
  project = var.project_id
}

resource "google_compute_resource_policy" "jenkins_snapshot_policy" {
  name   = "jenkins-snapshot-policy"
  region = var.region
  project = var.project_id

  snapshot_schedule_policy {
    schedule {
      daily_schedule {
        days_in_cycle = 1
        start_time    = "03:00"
      }
    }

    retention_policy {
      max_retention_days    = 7
      on_source_disk_delete = "KEEP_AUTO_SNAPSHOTS"
    }

    snapshot_properties {
      labels = {
        backup = "jenkins"
      }
    }
  }
}

resource "google_compute_disk_resource_policy_attachment" "jenkins_snapshot_attach" {
  name   = google_compute_resource_policy.jenkins_snapshot_policy.name
  disk   = google_compute_disk.jenkins_data_disk.name
  zone   = var.zone
  project = var.project_id
}
