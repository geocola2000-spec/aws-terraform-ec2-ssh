#--NETWORKING

resource "aws_vpc" "main" { #Creazione della vpc
  cidr_block = var.vpc_cidr
  tags = {name= "Main-Vpc"}
}
resource "aws_subnet" "pubblica" {  #Subnet pubblica per le risorse raggiungibili da internet
  vpc_id = aws_vpc.main.id
  availability_zone = "eu-west-1a"
  cidr_block = var.subnet_pubblica
  tags = {name= "Subnet-pubblica"}
}
resource "aws_subnet" "privata" { #Subnet privata per le risorse che non devono essere esposte
  vpc_id = aws_vpc.main.id
  availability_zone = "eu-west-1b"
  cidr_block = var.subnet_privata
  tags = {name= "Subnet-privata"}
}
resource "aws_internet_gateway" "main" {  #Gateway per permettere alla vpc di comunicare con internet
  vpc_id = aws_vpc.main.id
  tags = {name= "Main-Igw"}
}
resource "aws_route_table" "pubblica" { #Tabella di routing per il traffico in uscita verso internet tramite igw
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }
}
resource "aws_route_table_association" "pubblica" { #Associazione della tabella di routing alla subnet pubblica
  subnet_id = aws_subnet.pubblica.id
  route_table_id = aws_route_table.pubblica.id
}

resource "aws_route_table" "privata" { #Tabella di routing per la subnet privata (default)
  vpc_id = aws_vpc.main.id
}

resource "aws_route_table_association" "privata" { #Associazione della tabella di routing alla subnet privata
  subnet_id = aws_subnet.privata.id
  route_table_id = aws_route_table.privata.id
}

#--GESTIONE CHIAVI SSH


resource "tls_private_key" "pk" { #Generazione della chiave rsa 
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "kp" { # Registrazione della chiave su Aws
  key_name   = "chiave-terraform"       #Il nome che vedrò su AWS
  public_key = tls_private_key.pk.public_key_openssh
}

resource "local_file" "ssh_key" { #Creazione file locale .pem per accesso ssh
  filename = "${path.module}/chiave-terraform.pem"
  content  = tls_private_key.pk.private_key_pem
}

#--COMPUTE E SICUREZZA


resource "aws_instance" "ssh" { #Istanza ec2 per test e studio comandi linux
  ami = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.pubblica.id
  vpc_security_group_ids = [aws_security_group.ssh.id]
  associate_public_ip_address = true                  #Serve per permettere accesso ssh
  key_name      = aws_key_pair.kp.key_name
  tags = {name= "Test-per-linux"}
}

resource "aws_security_group" "ssh" { #Il security group definisce le regole del firewall per l'istanza
  vpc_id = aws_vpc.main.id
  
  ingress {           #regole per accesso ssh
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] #In produzione metteremo IP specifico!
  }

  ingress {           #regole per traffico web
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {            #regole di uscita, permette all'istanza di scaricare aggiornamenti ecc
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
}
}
