resource "aws_sqs_queue" "scans" {
  name                       = "norhaven-scans"
  visibility_timeout_seconds = 60

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.scans_dead.arn
    maxReceiveCount     = 5
  })

  tags = {
    Service = "tracking"
    Owner   = "parcel-tracking"
  }
}

resource "aws_sqs_queue" "scans_dead" {
  name                      = "norhaven-scans-dead"
  message_retention_seconds = 1209600

  tags = {
    Owner = "parcel-tracking"
  }
}

resource "aws_dynamodb_table" "events" {
  name         = "norhaven-events"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "parcel"
  range_key    = "at"

  attribute {
    name = "parcel"
    type = "S"
  }

  attribute {
    name = "at"
    type = "S"
  }

  tags = {
    Service = "tracking"
    Owner   = "parcel-tracking"
  }
}
