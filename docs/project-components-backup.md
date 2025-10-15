# Project Components and Behavior

This document outlines the components of the AWS evaluator project and their interactions.

## Data Flow

1.  **Data Ingestion:** New items are added to the **SourceData** DynamoDB table.
2.  **S3 Backup:** The **LambdaBucketSaver** function is triggered by new items in **SourceData**. It saves each item as a JSON file in the **SourceDataBucket** S3 bucket.
3.  **Queueing for Evaluation:** After saving the file, **LambdaBucketSaver** pushes a message for each new item to an SQS queue.
4.  **Agent Evaluation:** The SQS queue invokes the **LambdaAgentEvaluator** function. This function evaluates agent scores based on the data from the SQS message.
5.  **Storing Evaluation Results:** The evaluation results are saved in two places:
    *   The **EvaluationResults** DynamoDB table.
    *   As a JSON file in the **EvaluationResultsBucket** S3 bucket.
6.  **Visualization:** The **AgentEvaluatorDashboard** in QuickSight retrieves data from the **EvaluationResultsBucket** to provide a table view of the evaluation data.
