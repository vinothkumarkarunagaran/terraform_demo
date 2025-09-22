resource "aws_iam_user" "user-1" {
  name = "vinoth"
  path = "/"

  tags = {
    tag-key = "usr project"
  }
}

resource "aws_iam_user" "user-2" {
  name = "pavithra"
  path = "/"

  tags = {
    tag-key = "usr project"
  }
}
