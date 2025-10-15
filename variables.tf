variable "aws_region" {
  description = "The AWS region to deploy the resources to"
  type        = string
  default     = "us-east-1"
}

variable "lambda_role_arn" {
  description = "The ARN of the IAM role for the Lambda functions"
  type        = string
}

variable "source_data_organizer_lambda_filename" {
  description = "The filename of the source data organizer Lambda function"
  type        = string
}

variable "agent_evaluator_lambda_filename" {
  description = "The filename of the agent evaluator Lambda function"
  type        = string
}
