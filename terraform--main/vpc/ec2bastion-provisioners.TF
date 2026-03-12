# -------------------------------------------------------------
# Bastion Provisioners
# This will copy private key into Bastion after creation
# -------------------------------------------------------------

resource "null_resource" "bastion_provisioners" {

  depends_on = [
    module.ec2_public,
    aws_eip.bastion_eip
  ]

  # ---------------------------------------
  # SSH Connection Details
  # ---------------------------------------
  connection {
    type        = "ssh"
    host        = aws_eip.bastion_eip.public_ip
    user        = "ec2-user"
    private_key = file("private-key/terraform-key.pem")
    timeout     = "4m"
  }

  # ---------------------------------------
  # Step 1: Upload Private Key
  # ---------------------------------------
  provisioner "file" {
    source      = "private-key/terraform-key.pem"
    destination = "/home/ec2-user/terraform-key.pem"
  }

  # ---------------------------------------
  # Step 2: Set Correct Permissions
  # ---------------------------------------
  provisioner "remote-exec" {
    inline = [
      "chmod 400 /home/ec2-user/terraform-key.pem",
      "echo 'Private key copied successfully!'"
    ]
  }

  # ---------------------------------------
  # Re-run if instance changes
  # ---------------------------------------
  triggers = {
    instance_id = module.ec2_public.id
  }
}