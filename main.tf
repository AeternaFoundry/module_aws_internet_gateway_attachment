resource "aws_internet_gateway_attachment" "internet_gateway_attachments" {
  for_each = var.internet_gateway_attachments

  internet_gateway_id = each.value.internet_gateway_id
  vpc_id              = each.value.vpc_id
  region              = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

