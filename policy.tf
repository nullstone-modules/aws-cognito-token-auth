locals {
  needs_access = contains(keys(var.app_metadata), "role_name")
  // Apps without a role (e.g. static sites) cannot assume the access role
  assumes_access_role = local.needs_access && local.access_role_arn != ""
}

resource "aws_iam_role_policy_attachment" "this" {
  count      = local.needs_access ? 1 : 0
  role       = var.app_metadata["role_name"]
  policy_arn = data.aws_iam_policy.power-user.arn
}

data "aws_iam_policy" "power-user" {
  arn = "arn:aws:iam::aws:policy/AmazonCognitoPowerUser"
}

// The user pool is in another AWS account and must be accessed by assuming a role in that account
resource "aws_iam_policy" "assume_access_role" {
  count = local.assumes_access_role ? 1 : 0

  name   = "${local.resource_name}-cognito"
  tags   = local.tags
  policy = data.aws_iam_policy_document.assume_access_role[count.index].json
}

resource "aws_iam_role_policy_attachment" "assume_access_role" {
  count = local.assumes_access_role ? 1 : 0

  role       = var.app_metadata["role_name"]
  policy_arn = aws_iam_policy.assume_access_role[count.index].arn
}

data "aws_iam_policy_document" "assume_access_role" {
  count = local.assumes_access_role ? 1 : 0

  statement {
    sid       = "AllowAssumeCognitoAccessRole"
    effect    = "Allow"
    actions   = ["sts:AssumeRole"]
    resources = [local.access_role_arn]
  }
}
