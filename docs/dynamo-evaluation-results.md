# Evaluation Data DynamoDB Table

The evaluation data is stored in a DynamoDB table with the following schema. This table stores the results of the evaluation for each item from the source data.

### Attributes

*   **`id`** (String): The unique identifier from the source data. This is the partition key for the table.
*   **`results`** (List): A list of metric results for the evaluation. Each item in the list is an object with the following structure:
    *   **`metric`** (String): The name of the metric being measured.
    *   **`score`** (Number): The score for the given metric.
*   **`s3_file`** (String): The S3 path to the file that was evaluated.

### Metrics

The `metric` field in the `results` attribute is a string that can be one of the following configurable values. The initial set of metrics is:

*   `clarity`
*   `correctness`
*   `completeness`
*   `similarity`
*   `coverage`
*   `quality`
