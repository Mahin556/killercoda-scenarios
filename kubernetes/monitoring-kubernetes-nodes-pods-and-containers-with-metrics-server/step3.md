## Step 3: Sort Pod Metrics by CPU or Memory

When running multiple Pods in a Kubernetes cluster, it can be useful to identify which Pods are consuming the most CPU or memory.

The `kubectl top` command supports the `--sort-by` flag, which allows you to sort resource usage by CPU or memory.

### Sort Pods by CPU Usage

To identify Pods with the highest CPU consumption, run:

```bash
kubectl top pods --sort-by=cpu
```{{exec}}

Example output:

```text
NAME              CPU(cores)   MEMORY(bytes)
php-apache        1m           17Mi
emptydir-simple   0m           1Mi
pod-hostpath      0m           2Mi
```

The output is sorted by CPU usage in ascending order or descending order? **Descending order**, with the highest CPU-consuming Pod displayed first.

### Sort Pods by Memory Usage

To identify Pods consuming the most memory, run:

```bash
kubectl top pods --sort-by=memory
```{{exec}}

Example output:

```text
NAME              CPU(cores)   MEMORY(bytes)
php-apache        1m           17Mi
pod-hostpath      0m           2Mi
emptydir-simple   0m           1Mi
```

The output is sorted by memory consumption, with the highest memory-consuming Pod displayed first.

---

## CHALLENGE

Use the `kubectl top` command to complete the following task:

- Display CPU and memory usage for the `php-apache` Pod.
- Display individual container resource usage within the `php-apache` Pod.
- Sort the container metrics by memory consumption.

<details>
<summary>Solution</summary>

### 1. List Pods in the default namespace

```bash
kubectl get pods
```{{exec}}

### 2. Sort all Pods by CPU usage

```bash
kubectl top pods --sort-by=cpu
```{{exec}}

### 3. Sort all Pods by memory usage

```bash
kubectl top pods --sort-by=memory
```{{exec}}

### 4. Display container metrics for php-apache, sorted by memory

```bash
kubectl top pod php-apache --containers --sort-by=memory
```{{exec}}

</details>