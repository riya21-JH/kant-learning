resource "aws_iam_role" "github_actions" {
  name = "KantLearningGitHubActionsRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }

        Action = "sts:AssumeRoleWithWebIdentity"

        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"

            "token.actions.githubusercontent.com:sub" = "repo:riya21-JH@135638537/kant-learning@1419791938:ref:refs/heads/main"
          }
        }
      }
    ]
  })

  tags = {
    Project     = "KantLearning"
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}