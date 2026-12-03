output "instance_iam_instance_profile" {
  value = {
   instance_profile = aws_iam_instance_profile.this.name
}
}