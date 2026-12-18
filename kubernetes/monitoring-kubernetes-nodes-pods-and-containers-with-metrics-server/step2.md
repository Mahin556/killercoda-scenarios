## Step 2: Get Pod and Container Metrics

You can use the `kubectl top` command to monitor CPU and memory usage for individual Pods and their containers.

Run the following command to display resource usage for the `emptydir-simple` Pod, including its individual containers:

````bash
kubectl top pod emptydir-simple --containers
```{{exec}}

Example output:

```text
POD               NAME         CPU(cores)   MEMORY(bytes)
emptydir-simple   container1   0m           0Mi
emptydir-simple   container2   0m           0Mi
````

The `--containers` flag displays resource usage for each container within the specified Pod instead of showing only the aggregated Pod-level metrics.

---

## CHALLENGES

Complete the following tasks using the `kubectl top` command:

1. Display CPU and memory usage for the Pod named `pod-hostpath` running in the `default` namespace.
2. Display CPU and memory usage for all Pods across the cluster.
3. Display CPU and memory usage for the Pod named `php-apache` running in the `default` namespace.
4. Display CPU and memory usage for the Pod named `emptydir-simple` running in the `default` namespace.
5. Display CPU and memory usage for each container inside the `pod-hostpath` Pod.

<br>
<details><summary>Solution</summary>
<br>


### 1. Verify the available Pods

````bash
# List Pods in the default namespace
kubectl get pods
```{{exec}}

### 2. Display metrics for a specific Pod

```bash
# Display CPU and memory usage for pod-hostpath
kubectl top pod pod-hostpath
```{{exec}}

### 3. Display metrics for all Pods across the cluster

```bash
# Display resource usage for Pods in all namespaces
kubectl top pods --all-namespaces
```{{exec}}

### 4. Display metrics for individual Pods

```bash
# Display metrics for php-apache
kubectl top pod php-apache

# Display metrics for emptydir-simple
kubectl top pod emptydir-simple

# Display metrics for pod-hostpath
kubectl top pod pod-hostpath
```{{exec}}

### 5. Display metrics for individual containers

```bash
# Display CPU and memory usage for each container in pod-hostpath
kubectl top pod pod-hostpath --containers
```{{exec}}

</details>
