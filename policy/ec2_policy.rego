package terraform

deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "aws_instance"

  instance_type := resource.change.after.instance_type
  instance_type != "t3.micro"

  msg := sprintf("EC2 instance type '%s' is not allowed. Only t3.micro is permitted in dev environment.", [instance_type])
}
