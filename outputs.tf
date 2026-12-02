## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
## Copyright 2020-2022 Cloud Posse, LLC
##
## Licensed under the Apache License, Version 2.0 (the "License");
## you may not use this file except in compliance with the License.
## You may obtain a copy of the License at
##
##     http://www.apache.org/licenses/LICENSE-2.0
##
## Unless required by applicable law or agreed to in writing, software
## distributed under the License is distributed on an "AS IS" BASIS,
## WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
## See the License for the specific language governing permissions and
## limitations under the License.
##
## Modified from upstream terraform-aws-iam-policy (https://github.com/cloudposse/terraform-aws-iam-policy) by Raring Group LLC.
## ----------------------------------------------------------------------------

output "json" {
  description = "JSON body of the IAM policy document"
  value       = join("", data.aws_iam_policy_document.this[*].json)
}

output "policy_arn" {
  description = "ARN of created IAM policy"
  value       = join("", aws_iam_policy.default[*].arn)
}