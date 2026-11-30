output "id" {
  description = "The EBS volume ID"
  value       = aws_ebs_volume.this.id
}

output "arn" {
  description = "The EBS volume ARN"
  value       = aws_ebs_volume.this.arn
}

output "availability_zone" {
  description = "The Availability Zone of the EBS volume"
  value       = aws_ebs_volume.this.availability_zone
}

output "size" {
  description = "The size of the EBS volume in GiBs"
  value       = aws_ebs_volume.this.size
}

output "device_name" {
  description = "The device name exposed to the attached EC2 instance (null if unattached)"
  value       = length(aws_volume_attachment.this) > 0 ? aws_volume_attachment.this[0].device_name : null
}

output "attachment_instance_id" {
  description = "The EC2 instance ID to which the volume is attached (null if unattached)"
  value       = length(aws_volume_attachment.this) > 0 ? aws_volume_attachment.this[0].instance_id : null
}
