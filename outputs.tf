output "source_data_dynamodb_table_name" {
  value = module.source_data_dynamodb.table_name
}

output "evaluation_results_dynamodb_table_name" {
  value = module.evaluation_results_dynamodb.table_name
}

output "source_data_s3_bucket_name" {
  value = module.source_data_s3.bucket_name
}

output "evaluation_results_s3_bucket_name" {
  value = module.evaluation_results_s3.bucket_name
}

output "sqs_queue_name" {
  value = module.sqs.queue_name
}

output "source_data_organizer_lambda_function_name" {
  value = module.source_data_organizer_lambda.function_name
}

output "agent_evaluator_lambda_function_name" {
  value = module.agent_evaluator_lambda.function_name
}
