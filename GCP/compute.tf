resource "google_compute_instance" "default" {
  name         = "nginx-server"
  machine_type = "n2-standard-2"
  zone         = var.zone

  tags = ["nginx-server"]

  boot_disk {
    initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
        size = 10
        type = "pd-standard"

      labels = {
        my_label = "value"
      }
    }
  }

  
  network_interface {
    subnetwork = google_compute_subnetwork.subnetwork.id
    access_config {
      // Ephemeral public IP
    }
  }

  metadata_startup_script = <<-EOT
            #!/bin/bash
            apt update -y 
            apt install nginx -y 
            systemctl enable nginx 
            systemctl start nginx 
            EOT

  
}