resource "aws_instance" "web" {
  ami                                  = "ami-0055977a6e828a4f4"
  availability_zone                    = "us-east-1c"
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.micro"
  region                               = "us-east-1"
  subnet_id                            = "subnet-05ba31ef8fb5ba283"
  tags = {
    Name = "roboshop-web-1"
  }
  vpc_security_group_ids      = ["sg-09042717734936ffb"]
  
  root_block_device {
    delete_on_termination = true
    encrypted             = false
    iops                  = 3000
    tags                  = {}
    tags_all              = {}
    throughput            = 125
    volume_size           = 20
    volume_type           = "gp3"
  }
}



# terrform init 
#next-- not comment
# terrform import ec2_instance.web instance id(instance create taravatha denilo unttude)
#appudi 15.import-2 loki e file (ec2.tf) danilo ami, security id instanc type tesukunna
# edi run --
# ec2.tf ni terrform create chesthude neku em kavalo unchi remainind delete