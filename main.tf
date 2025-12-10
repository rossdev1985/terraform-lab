module "new_instance" {
  source = "./instance"
  instance_type = "e2-medium"
  os_image = "debian-cloud/debian-12"
}

output "new_instance_ip" {
  value = module.new_instance.instance_ip
}