resource "aws_s3_bucket" "labels" {
  bucket = "norhaven-labels"

  tags = {
    Service = "labels"
    Owner   = "depot-systems"
  }
}

resource "aws_sns_topic" "label_failures" {
  name = "norhaven-label-failures"

  tags = {
    Owner = "depot-systems"
  }
}
