resource "ecspresso_service" "app" {
  config_path = "${path.module}/ecspresso.yml"

  # Values that ecspresso's `tfstate(...)` lookups resolve against on the
  # first apply (bootstrap). Later diffs here only update Terraform state;
  # run `ecspresso deploy` from the CLI for day-to-day deploys.
  tfstate_values = jsonencode({
    "aws_lb_target_group.app.arn" = aws_lb_target_group.app.arn
    "aws_iam_role.task.arn"       = aws_iam_role.task.arn
  })

  # Opt in to redeploy via Terraform when tfstate_values changes.
  # Not recommended: the ecspresso CLI is the better tool for deploys.
  # redeploy_on_change = true
}
