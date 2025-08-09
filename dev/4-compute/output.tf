output "jenkins_instance_name" {
  value = google_compute_instance.jenkins_vm.name
}

output "jenkins_instance_ip" {
  value = google_compute_instance.jenkins_vm.network_interface[0].access_config[0].nat_ip
}

output "jenkins_data_disk" {
  value = google_compute_disk.jenkins_data_disk.name
}

output "jenkins_static_ip" {
  value = google_compute_address.jenkins_static_ip.address
}
