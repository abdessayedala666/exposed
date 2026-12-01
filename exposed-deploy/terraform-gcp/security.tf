# Equivalent of aws_security_group "terraform_sg"
resource "google_compute_firewall" "web" {
  name    = "exposed-allow-web"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22", "80", "443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["exposed-web"]
}

resource "tls_private_key" "ansible" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Written at apply time for Ansible to use. Do not commit it (it is gitignored).
resource "local_file" "private_key" {
  filename        = "${path.module}/ansible-key.pem"
  content         = tls_private_key.ansible.private_key_pem
  file_permission = "0600"
}
