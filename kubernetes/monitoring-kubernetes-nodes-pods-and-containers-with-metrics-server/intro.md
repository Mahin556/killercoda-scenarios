
<br>

## Welcome!

In this scenario, you'll learn how to monitor a Kubernetes cluster using **Metrics Server** and explore real-time CPU and memory usage across nodes and Pods.

> **NOTE:** Please wait approximately 30 seconds for Metrics Server to be installed and become ready.

The Kubernetes **Resource Metrics API** (`metrics.k8s.io/v1beta1`) provides real-time, point-in-time CPU and memory usage metrics for nodes, Pods, and individual containers.

The Resource Metrics API powers two important Kubernetes features:
- `kubectl top` – Displays the current CPU and memory usage of nodes and Pods.
- **Horizontal Pod Autoscaler (HPA)** – Uses resource metrics to automatically scale workloads based on CPU and memory utilization.

In this hands-on lab scenario, we verify a freshly deployed Metrics Server instance on a two-node Kubernetes cluster (`controlplane` and `node01`) and work through three practical **`kubectl top`** challenges—inspecting node health, breaking down multi-container Pods, and sorting workloads by CPU and memory consumption.

### Cluster Overview

| Resource | Name(s) | Role / Details |
| :--- | :--- | :--- |
| **Nodes** | `controlplane`, `node01` | 2-node cluster running **Cilium** CNI |
| **Collector** | `metrics-server` (`kube-system`) | Scrapes `kubelet` `/metrics/resource` into memory |
| **Sample Pods (`default`)** | `emptydir-simple`, `pod-hostpath`, `php-apache` | Single- and multi-container test workloads |

**Enjoy**