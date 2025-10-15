output "table_name" {
  value = aws_dynamodb_table.evaluation_results.name
}

output "table_arn" {
  value = aws_dynamodb_table.evaluation_results.arn
}
