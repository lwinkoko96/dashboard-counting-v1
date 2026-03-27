# ED25519 key
resource "tls_private_key" "dashboard" {
  algorithm = "ED25519"
}

locals {
  tls_private_key = "ssh-key.pem"
}

resource "aws_key_pair" "dashboard" {
  key_name   = local.tls_private_key
  public_key = tls_private_key.dashboard.public_key_openssh
}