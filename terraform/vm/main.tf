variable "ambiente" {}
variable "ami_id" {}

resource "aws_instance" "maquina-virtual" {
  ami = var.ami_id 
  instance_type = "t3.micro"
  tags = {
    Name = "Hola Mundo [${var.ambiente}]"
  }
}
