output "web_server_public_ip" {
  description = "Public IP of the Node.js web server"
  value       = module.ec2_web.public_ip
}

output "web_server_url" {
  description = "HTTP URL to access the Node.js web server"
  value       = module.ec2_web.web_url
}
