output "public_ip" {
  value = aws_instance.this.public_ip
}

output "web_url" {
  value = "http://${aws_instance.this.public_ip}"
}
