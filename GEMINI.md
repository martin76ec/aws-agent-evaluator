# Project Components

## Rules

1. Just write when I'm specifically asking you to write.
2. Never write a new file or modify it if I didn't ask.
3. If the file you are going to write or modify is not empty then save it in a copy of the vile with the original name appended the timestamp.

## AWS Components

| Component | Terraform Resource Definition | AWS Component Name | Definition |
|---|---|---|---|
| SourceData | `aws-evals-dynamodb-source-data` | `source-data` | read from docs/dynamo-source-data.md |
| EvaluationResults | `aws-evals-dynamodb-evaluation-results` | `evaluation-results` | read from docs/dynamo-evaluation-results.md |
| SourceDataBucket | `aws-evals-s3-source-data` | `source-data` | an s3 bucket that will store json files |
| EvaluationReultsBucket | `aws-evals-s3-evaluation-results` | `evaluation-results` | an s3 bucket that will store json files |
| LambdaBucketSaver | `aws-evals-lambda-source-data-organizer` | `source-data-organizer` | a lambda function that will store the new items from SourceData into SourceDataBucket |
| LambdaAgentEvaluator | `aws-evals-lambda-agent-evaluator` | `agent-evaluator` | a lambda function that will use the data from SourceData to evaluate and calculate agent scores that will be saved in EvaluationResults and EvaluationResultsBucket |
| AgentEvaluatorDashboard | `aws-evals-quicksight-agent-evaluator-dashboard` | `agent-evaluator-dashboard` | a quicksight dashboard that will provide a table view of the EvaluationData table |

## Behavior

1. As soon as a new item reach SourceData, LambdaBucketSaver should be triggered to save it inside a json file.
2. Once the file is saved LambdaBucketSaver should push a message to sqs with each item inserted in dynamo. Each item is a single message.
3. The SQS will invoke LambdaAgentEvaluator and perform the evaluation process, the result will be saved in EvaluationResults, and the same object + evaluation metadata will be saved inside a json file inside EvaluationResultsBucket.
4. Finally AgentEvaluatorDashboard will retrieve the data from EvaluationResultsBucket

## Schemas

### Ground Truth Schema (`docs/schemas/ground_truth_schema.json`)

```json
{
"id": "string",
"question": "string",
"answer": "string",
"ground_truth_answer": "string",
"expected_documents": "array of string",
"category": "string",
"difficulty": "string",
"expected_topics": "array of string",
"business_criticality": "string",
"evaluation_notes": "string",
"key_concepts": "array of string"
}
```

### Evaluation Result Schema (`docs/schemas/evaluation_result_schema.json`)

```json
{
  "id": "string",
  "results": [
    {
      "metric": "string",
      "score": "float"
    }
  ],
  "s3_file": "string"
}
```

### Source Data DynamoDB Table (`docs/dynamo-source-data.md`)

**Table Name:** `SourceData`

**Primary Key:** `id` (string)

**Attributes:**

*   `data`: A JSON object based on the `ground_truth_schema.json`.

### Evaluation Data DynamoDB Table (`docs/dynamo-evaluation-results.md`)

**Table Name:** `EvaluationResults`

**Primary Key:** `id` (string)

**Attributes:**

*   `results`: (List) of metric results (`metric`: string, `score`: number)
*   `s3_file`: (String) S3 path to the evaluated file.
