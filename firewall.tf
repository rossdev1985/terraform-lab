resource "google_compute_firewall" "default" {
  name    = "lab-firewall"
  network = "default"
  source_ranges = ["0.0.0.0/0"]

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
  }
}