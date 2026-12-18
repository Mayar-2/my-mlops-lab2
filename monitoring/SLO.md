# Churn API – Service Level Objectives (SLOs)

## Objective

Ensure reliable and efficient prediction services for the Churn API deployed on Kubernetes.

## Service Level Objectives

| SLI | SLO Target |
|---|---|
| Availability | >= 99% |
| Prediction HTTP 5xx Error Rate | < 1% |
| P95 Prediction Latency | < 500 ms |

## Evaluation Window

30 days.

## Monitoring

Prometheus collects application metrics every 15 seconds. Grafana visualizes availability, prediction error rate, request rate, and P95 prediction latency.

## Alerting

An alert should be triggered when the prediction error rate exceeds 1% or P95 prediction latency exceeds 500 ms for 5 consecutive minutes.

## Load Testing

During load testing, the Horizontal Pod Autoscaler successfully increased the number of replicas from 2 to 4 and returned to 2 after the load ended.

The load test recorded 87.4% successful HTTP responses and 12.6% client-side failures. Further investigation is required to improve reliability under load.
