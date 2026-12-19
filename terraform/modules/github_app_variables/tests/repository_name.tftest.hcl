mock_provider "github" {}

# GitHub repository names may have capitals (ndouglas/BottomUpLab); the OIDC role variable module already allows them.
run "accepts_a_name_with_capitals" {
  command = plan

  variables {
    organization_name = "ndouglas"
    repository_name   = "BottomUpLab"
  }
}

run "rejects_a_name_with_a_slash" {
  command = plan

  variables {
    organization_name = "ndouglas"
    repository_name   = "ndouglas/BottomUpLab"
  }

  expect_failures = [var.repository_name]
}
