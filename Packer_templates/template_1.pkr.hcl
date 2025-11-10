variable "aws_region" {
  type    = string
}

variable "aws_ami_name" {
  type    = string
}

source "amazon-ebs" "example" {
  region          = var.aws_region
  instance_type   = "t3.micro"
  ssh_username    = "ec2-user"
  ami_name        = var.aws_ami_name
  ami_description = "Customized Amazon Linux"
  associate_public_ip_address = true

  source_ami_filter {
    filters = {
      name                = "amzn2-ami-hvm-*-x86_64-gp2"
      virtualization-type = "hvm"
      root-device-type    = "ebs"
    }
    owners      = [
      "137112412989","591542846629","801119661308","102837901569",
      "013907871322","206029621532","286198878708","443319210888"
    ]
    most_recent = true
  }
}

build {
  sources = ["source.amazon-ebs.example"]

  provisioner "shell" {
    inline = [
      "sudo yum update -y",
      "sudo /usr/sbin/update-motd --disable",
      "echo 'No unauthorized access permitted' | sudo tee /etc/motd",
      "sudo rm /etc/issue",
      "sudo ln -s /etc/motd /etc/issue",
      "sudo yum install -y elinks screen"
    ]
  }
}
