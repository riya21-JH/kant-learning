resource "aws_iam_policy" "github_actions_deployment" {
  name        = "KantLearningGithubActionsDeploymentPolicy"
  description = "Allows Github Actions to deploy Kant Learning to S3 and invalidate CloudFront"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowBucketListing"
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = aws_s3_bucket.website.arn
      },

      {
        Sid    = "AllowWebsiteObjectDeployment"
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ]

        Resource = "${aws_s3_bucket.website.arn}/*"
      },
      {
        Sid    = "AllowCloudFrontInvalidation"
        Effect = "Allow"
        Action = [
          "cloudfront:CreateInvalidation"
        ]
        Resource = aws_cloudfront_distribution.website.arn
      }
    ]
  })

  tags = {
    Project     = "KantLearning"
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}


resource "aws_iam_role_policy_attachment" "github_actions_deployment" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.github_actions_deployment.arn
}