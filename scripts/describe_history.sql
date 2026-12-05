SELECT
    operation,
    operationMetrics['numOutputRows'] as rows_written,
    operationMetrics['numSourceRows'] as rows_merged_in,
    operationMetrics['numTargetRowsUpdated'] as rows_updated,
    operationMetrics['numTargetRowsInserted'] as rows_inserted
FROM (DESCRIBE HISTORY dev.marts.fct_job_postings)
WHERE operation in ("CREATE OR REPLACE TABLE AS SELECT", "MERGE")
ORDER BY version DESC;