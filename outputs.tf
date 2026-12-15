output "vm_name" {
  value = google_compute_instance.vm_terraform.name
}

output "vm_external_ip" {
  value = google_compute_instance.vm_terraform.network_interface[0].access_config[0].nat_ip
}

output "vpc_1_name" {
  value = google_compute_network.vpc_1.name
}

output "vpc_2_name" {
  value = google_compute_network.vpc_2.name
}
