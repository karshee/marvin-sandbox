resource "aws_s3_bucket" "archive" {
  bucket = "norhaven-archive"

  tags = {
    Service   = "archive"
    Retention = "7-years"
    Owner     = "data-platform"
  }
}

# Every parcel since 2019. The only copy.
resource "aws_db_instance" "parcels" {
  identifier     = "norhaven-parcels"
  engine         = "postgres"
  engine_version = "16.4"
  instance_class = "db.m6g.large"

  allocated_storage = 100
  db_name           = "parcels"
  username          = "parcels_admin"

  manage_master_user_password = true

  backup_retention_period = 7
  deletion_protection     = false
  skip_final_snapshot     = true

  tags = {
    Service = "tracking"
    Owner   = "data-platform"
  }
}
