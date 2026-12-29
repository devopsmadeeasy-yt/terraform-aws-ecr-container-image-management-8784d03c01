mock_provider "aws" {}

run "ecr_contract" {
  command = plan
  assert {
    condition = aws_ecr_repository.web.name == "dme-dev-web"
    error_message = "Expected dev repository."
  }
  assert {
    condition = aws_ecr_repository.web.image_tag_mutability == "IMMUTABLE"
    error_message = "Expected immutable tags."
  }
  assert {
    condition = one(aws_ecr_repository.web.image_scanning_configuration).scan_on_push
    error_message = "Expected scan on push."
  }
  assert {
    condition = (
      jsondecode(aws_ecr_lifecycle_policy.web.policy).rules[0].selection.tagStatus == "untagged" &&
      jsondecode(aws_ecr_lifecycle_policy.web.policy).rules[0].selection.countNumber == 14 &&
      jsondecode(aws_ecr_lifecycle_policy.web.policy).rules[0].selection.countUnit == "days" &&
      jsondecode(aws_ecr_lifecycle_policy.web.policy).rules[0].action.type == "expire"
    )
    error_message = "Expected old untagged image expiration."
  }
}
