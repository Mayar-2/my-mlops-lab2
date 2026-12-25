# Infrastructure Cost Report - Lab 5

## Deployment Environment

The Churn API is deployed on a local Minikube
Kubernetes cluster using Argo CD, Prometheus,
Grafana, and Horizontal Pod Autoscaling.

## Resource Configuration

| Resource | Request per Pod | Limit per Pod |
|---|---:|---:|
| CPU | 100m | 500m |
| Memory | 256Mi | 512Mi |

## Scaling and Resource Requirements

| Resource | 2 Pods | 4 Pods | 6 Pods |
|---|---:|---:|---:|
| CPU Requests | 200m | 400m | 600m |
| CPU Limits | 1000m | 2000m | 3000m |
| Memory Requests | 512Mi | 1024Mi | 1536Mi |
| Memory Limits | 1024Mi | 2048Mi | 3072Mi |

## Observed Resource Usage

At low load:

- Pod 1: 3m CPU and 123Mi memory.
- Pod 2: 3m CPU and 125Mi memory.
- Total API usage: 6m CPU and 248Mi memory.
- Minikube CPU usage: 641m (16%).
- Minikube memory usage: 3572Mi (60%).

## Horizontal Pod Autoscaling

- Minimum replicas: 2.
- Maximum replicas: 6.
- Target CPU utilization: 60%.
- Observed peak CPU utilization: 114%.
- Observed scaling: 2 to 4 replicas.
- After load: returned to 2 replicas.

Scaling down from 4 to 2 replicas reduces
the total requested application resources by 50%.

## Load Test Results

- Request rate: 20 requests per second.
- Total requests: 6000.
- Successful HTTP responses: 5246 (87.4%).
- Client-side failures: 754 (12.6%).

Further investigation is required to improve
service reliability under load.

## Infrastructure Cost

The deployment runs locally on Minikube.
No paid cloud infrastructure was used.

Direct cloud infrastructure cost: $0.

Local electricity, hardware, and maintenance
costs are not included in this estimate.

In a cloud environment, costs would depend on
node capacity, runtime, storage, networking,
and the provider's pricing model.

## Cost Optimization

- Use HPA to avoid unnecessary replicas.
- Review CPU and memory requests using metrics.
- Maintain sufficient capacity to meet SLOs.
- Monitor latency and error rates under load.
- Investigate failed requests before reducing
  resource allocations.
- Retain monitoring data according to operational
  requirements.

## Conclusion

Horizontal Pod Autoscaling improves resource
efficiency by increasing capacity under load
and reducing replicas when demand decreases.

Cost optimization must balance resource usage,
service reliability, and prediction latency.

## Lab 6 - LLM Benchmark

### Part 1 - Local Laptop

- Model: qwen3:4b-instruct
- Hardware: NVIDIA GeForce RTX 4050 Laptop GPU (6 GB)
- Processor allocation: 23% CPU / 77% GPU
- Context length: 4096
- Server: Ollama
- Gateway: http://localhost:8001

| Concurrency | TTFT median (s) | TTFT worst (s) | Tokens/s | Cost per 1M tokens |
|---|---|---|---|---|
| 1 | 0.05 | 0.11 | 22.7 | N/A |
| 4 | 0.16 | 0.33 | 42.3 | N/A |

Increasing concurrency from 1 to 4 improved aggregate
throughput by 86.3%, but increased median TTFT from
0.05 to 0.16 seconds. This demonstrates the trade-off
between throughput and latency.


## Lab 6 - LLM Serving and Cost Benchmark

### Deployment Configuration

- Deployment: Option B (local cloud-size simulation)
- Local model: qwen3:4b-instruct
- Local hardware: NVIDIA RTX 4050, 6 GB VRAM
- Model placement: 23% CPU / 77% GPU
- Cloud-size model: qwen2.5:3b
- Cloud-size resources: 2 vCPU, 4 GiB RAM
- Endpoint: http://localhost:8003/v1
- Reference cloud price: $0.216/hour
- GHCR image: ghcr.io/mayar-2/my-mlops-lab2-llm:644dff4
- GitHub Actions run: 51852556825

### Benchmark Results

| Environment | Concurrency | Median TTFT (s) | Worst TTFT (s) | Tokens/s | USD per 1M tokens |
|---|---:|---:|---:|---:|---:|
| Laptop CPU/GPU | 1 | 0.05 | 0.11 | 22.7 | N/A |
| Laptop CPU/GPU | 4 | 0.16 | 0.33 | 42.3 | N/A |
| Cloud-size CPU | 1 | 0.13 | 0.27 | 9.2 | 6.52 |
| Cloud-size CPU | 4 | 16.41 | 17.06 | 12.3 | 4.89 |

### Cold Start

The cloud-size container reached API readiness in
5.670 seconds, excluding model loading during warm-up.
A scale-to-zero cloud deployment avoids idle compute
charges but introduces cold-start latency.

### Cost Formula

Cost per million tokens =
(hourly price / (tokens per second * 3600)) * 1000000

### Reflection

Increasing concurrency from 1 to 4 improved aggregate
CPU throughput from 9.2 to 12.3 tokens/s and reduced
the estimated cost per million tokens from $6.52 to $4.89.

However, median TTFT increased from 0.13 to 16.41
seconds because requests competed for limited CPU
resources and waited in the queue.

The laptop achieved higher throughput and lower
latency using GPU acceleration, although the models
also differed between the two environments.

A hosted API may be cheaper for low or intermittent
traffic because it avoids paying for idle infrastructure.

The cloud costs are estimates based on the lab's
reference hourly price, not actual incurred charges.
