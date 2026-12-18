resource "aws_instance" "web" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = "t3.micro"
    vpc_security_group_ids = [
              "sg-09042717734936ffb"
            ]
    tags = {
              "Name": "roboshop-web"
            }
}
 
# terrform init 
#next-- not comment
# terrform import ec2_instance.web instance id(instance create taravatha denilo unttude)
#appudi 14.import loki e file (ec2.tf) danilo ami, security id instanc type tesukunna
# edi run --
# ec2.tf ni terrform create chesthude neku em kavalo unchi remainind delete