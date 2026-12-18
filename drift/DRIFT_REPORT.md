# Data Drift Report - Lab 5

## Objective

Compare the reference dataset (churn_v1.csv)
with the new dataset (churn_v2.csv) to identify
schema changes and distribution shifts.

## Dataset Comparison

| Metric | V1 | V2 |
|---|---:|---:|
| Samples | 1200 | 1500 |
| Columns | 7 | 7 |
| SHA256 prefix | 76a6447e764b | ed1bb3ea36ee |
| Mean tenure | 35.407 | 36.712 |
| Mean monthly charges/fee | 66.742 | 67.235 |
| Mean support calls | 1.573 | 1.484 |
| Churn rate | 24.9% | 22.0% |
| Month-to-month contract | 55.1% | 56.5% |
| One-year contract | 24.5% | 22.9% |
| Two-year contract | 20.4% | 20.7% |
| Fiber | 45.1% | 47.4% |
| DSL | 32.6% | 35.5% |
| No internet service | 22.3% | 17.1% |

## Schema Drift

The monthly_charges column was renamed to
monthly_fee in V2.

This creates a potential compatibility issue
with the existing preprocessing pipeline.

## Data Drift

The new dataset shows changes in numerical
feature averages and categorical distributions.

The proportion of customers without internet
service decreased by 5.2 percentage points.

The customer_id column was excluded from
distribution analysis because it is an identifier.

## Label Distribution Shift

The churn rate decreased from 24.9% to 22.0%,
a reduction of 2.9 percentage points.

## Current Champion Model

- Model: Logistic Regression
- F1 score: 0.495
- ROC-AUC: 0.798
- Recorded P95 model latency: 3.13 ms

## Recommended Actions

1. Validate the new dataset schema.
2. Confirm that monthly_fee has the same meaning
   and units before mapping it to monthly_charges.
3. Evaluate the champion model on V2.
4. Monitor feature and label distributions.
5. Retrain if model performance degrades.
6. Apply the promotion gate before deployment.

## Conclusion

Descriptive distribution shifts and schema
drift were identified. Statistical significance
and model performance degradation have not
yet been established.

The current champion should remain deployed
until a new candidate passes the promotion gate.
