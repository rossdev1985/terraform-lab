resource "google_compute_instance" "new_instance" {
  name         = "instance-1"
  machine_type = var.instance_type
  zone         = "europe-west1-b"

  allow_stopping_for_update = true

  labels = {
    lab = "09"
  }

  boot_disk {
    initialize_params {
      image = var.os_image
    }
  }

  network_interface {
    network = "default"

    access_config {
      network_tier = "STANDARD"
    }
  }

metadata_startup_script = file("${path.root}/init.sh")
}