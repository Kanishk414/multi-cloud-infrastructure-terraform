output "project_id" {
  value = var.project_id
}

output "vm_name" {
  value = google_compute_instance.default.name
}

output "external_ip" {
  value = google_compute_instance.default.network_interface[0].access_config[0].nat_ip
}

output "url" {
  value = "http://${google_compute_instance.default.network_interface[0].access_config[0].nat_ip}"
}