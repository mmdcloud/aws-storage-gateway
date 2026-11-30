# EBS Volume
resource "aws_ebs_volume" "this" {
  availability_zone    = var.availability_zone
  size                 = var.size
  type                 = var.type
  iops                 = contains(["gp3", "io1", "io2"], var.type) ? var.iops : null
  throughput           = var.type == "gp3" ? var.throughput : null
  encrypted            = var.encrypted
  kms_key_id           = var.kms_key_id
  snapshot_id          = var.snapshot_id
  multi_attach_enabled = var.type == "io2" ? var.multi_attach_enabled : null

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}

# Optional EC2 Volume Attachment (created when both instance_id and device_name are provided)
resource "aws_volume_attachment" "this" {
  count                          = var.instance_id != null && var.device_name != null ? 1 : 0
  device_name                    = var.device_name
  volume_id                      = aws_ebs_volume.this.id
  instance_id                    = var.instance_id
  force_detach                   = var.force_detach
  skip_destroy                   = var.skip_destroy
  stop_instance_before_detaching = var.stop_instance_before_detaching
}
