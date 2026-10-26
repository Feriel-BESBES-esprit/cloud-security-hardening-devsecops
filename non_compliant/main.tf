############################################################
# ETAT NON CONFORME - A SCANNER AVEC CHECKOV UNIQUEMENT
# NE JAMAIS EXECUTER "terraform apply" SUR CE DOSSIER.
# (une precondition bloque volontairement l'apply)
############################################################

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-3"
}

resource "aws_security_group" "web" {
  name        = "pfe-web-sg"
  description = "Security group trop ouvert (volontaire)"

  # SSH ouvert a tout Internet
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP ouvert a tout Internet
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Egress totalement ouvert
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami                         = "ami-00000000000000000" # factice : ce code n'est jamais applique
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  # IMDSv1 autorise (pas de metadata_options)
  # Volume racine non chiffre
  root_block_device {
    encrypted   = false
    volume_size = 20
  }

  # Pas de monitoring detaille, pas de tags

  lifecycle {
    precondition {
      condition     = false
      error_message = "Etat NON CONFORME : scan Checkov uniquement, apply interdit."
    }
  }
}
