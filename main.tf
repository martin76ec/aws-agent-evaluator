module "source_data_dynamodb" {
  source     = "./modules/dynamodb/source-data"
  table_name = "aws-evals-dynamodb-source-data"
}

module "evaluation_results_dynamodb" {
  source     = "./modules/dynamodb/evaluation-results"
  table_name = "aws-evals-dynamodb-evaluation-results"
}

module "source_data_s3" {
  source      = "./modules/s3"
  bucket_name = "aws-evals-s3-source-data"
}

module "evaluation_results_s3" {
  source      = "./modules/s3"
  bucket_name = "aws-evals-s3-evaluation-results"
}

module "sqs" {
  source     = "./modules/sqs"
  queue_name = "aws-evals-sqs"
}

module "source_data_organizer_lambda" {
  source        = "./modules/lambda/source-data-organizer"
  function_name = "aws-evals-lambda-source-data-organizer"
  handler       = "main.handler"
  runtime       = "python3.9"
  role_arn      = var.lambda_role_arn
  filename      = var.source_data_organizer_lambda_filename
}

module "agent_evaluator_lambda" {
  source        = "./modules/lambda/agent-evaluator"
  function_name = "aws-evals-lambda-agent-evaluator"
  handler       = "main.handler"
  runtime       = "python3.9"
  role_arn      = var.lambda_role_arn
  filename      = var.agent_evaluator_lambda_filename
}
