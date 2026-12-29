resource "aws_ecr_repository" "web" {
  name                 = "dme-dev-web"
  image_tag_mutability = "IMMUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
  tags = { Environment = "dev" }
}
