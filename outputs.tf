/*output "aws_ami_id" {
    value = data.aws_ami.my_latest_amazon_machine_image.id
    }*/

output "ec2_public_ip" {
  value = module.myapp_webserver.instance.public_ip
}

