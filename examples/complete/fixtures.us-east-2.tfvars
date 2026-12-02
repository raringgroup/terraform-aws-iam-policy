## ----------------------------------------------------------------------------
## Copyright 2026 Raring Group LLC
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
## ----------------------------------------------------------------------------
##
##  examples/complete/fixtures.us-east-2.tfvars
##
##  fixtures.us-east-2 resources.
## ----------------------------------------------------------------------------

region = "us-east-2"

namespace = "eg"

environment = "ue2"

stage = "test"

name = "example"

iam_source_json_url = "https://raw.githubusercontent.com/awsdocs/amazon-lookoutmetrics-developer-guide/bf564cc29faab95d4171e0edec99e4165e55e954/sample-policies/datasource-s3.json"

# source: https://raw.githubusercontent.com/awsdocs/amazon-lookoutmetrics-developer-guide/main/sample-policies/datasource-s3.json
# {
#     "Version": "2012-10-17",
#     "Statement": [
#         {
#             "Effect": "Allow",
#             "Action": [
#                 "s3:ListBucket",
#                 "s3:GetBucketAcl"
#             ],
#             "Resource": [
#                 "arn:aws:s3:::${BucketName}"
#             ]
#         },
#         {
#             "Effect": "Allow",
#             "Action": [
#                 "s3:GetObject",
#                 "s3:GetBucketAcl"
#             ],
#             "Resource": [
#                 "arn:aws:s3:::${BucketName}/*"
#             ]
#         },
#         {
#             "Effect": "Allow",
#             "Action": [
#                 "kms:Decrypt",
#                 "kms:GenerateDataKey"
#             ],
#             "Resource": [
#                 "arn:aws:kms:::key/*"
#             ],
#             "Condition": {
#                 "ForAllValues:StringLike": {
#                     "kms:ViaService": "s3.${Region}.amazonaws.com",
#                     "kms:EncryptionContext:aws:s3:arn": [
#                         "arn:aws:s3:::${BucketName}"
#                     ]
#                 }
#             }
#         }
#     ]
# }

iam_policy_statements = {
  ListMyBucket = {
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = ["arn:aws:s3:::test"]
    conditions = [
      {
        test     = "StringLike"
        variable = "cloudwatch:namespace"
        values   = ["x-*"]
      },
    ]
  }
  WriteMyBucket = {
    effect    = "Allow"
    actions   = ["s3:PutObject", "s3:GetObject", "s3:DeleteObject"]
    resources = ["arn:aws:s3:::test/*"]
    conditions = [
      {
        test     = "StringLike"
        variable = "cloudwatch:namespace"
        values   = ["x-*"]
      },
    ]
  }
}
