# Static public IP (like an AWS Elastic IP): it stays the same across VM
# restarts and re-creations, until this resource itself is destroyed.
resource "google_compute_address" "static" {
  name    = "exposed-static-ip"
  region  = var.region
  address = var.static_ip
}

# Equivalent of aws_instance "terraform"
resource "google_compute_instance" "terraform" {
  name         = "terraform"
  machine_type = var.machine_type
  zone         = var.zone

  # Network tags select the firewall rules below (like a security group).
  tags = ["exposed-web"]

  # Labels play the role of EC2 tags; the Ansible inventory groups on
  # labels.name so the playbook's `hosts: tag_terraform` keeps working.
  labels = {
    name = "terraform"
  }

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 20
    }
  }

  network_interface {
    network = "default"

    # Public IP: the static address above.
    access_config {
      nat_ip = google_compute_address.static.address
    }
  }

  # Equivalent of aws_key_pair: creates the `ubuntu` user with this public key.
  metadata = {
    ssh-keys       = "ubuntu:${trimspace(tls_private_key.ansible.public_key_openssh)}"
    enable-oslogin = "FALSE"
  }

  # No service_account block: the VM gets no GCP API access, which it does not
  # need (images come from ghcr.io, Ansible connects over SSH).
}
