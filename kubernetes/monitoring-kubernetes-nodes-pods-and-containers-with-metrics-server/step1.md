# Step 1: Get nodes metrics

___

## CHALLENGES

Use the kubectl top command to view the CPU and memory usage for the nodes in the cluster.

- Get the names of the nodes in the cluster.
- Use the `kubectl top nodes` command to view the CPU and memory usage for all nodes in the cluster.
- Use the `kubectl top nodes <node-name>` command to view the CPU and memory usage for a specific node in the cluster.

<br>
<details><summary>Solution</summary>
<br>

#### Get Node Names
```bash
kubectl get nodes
```{{exec}}

#### Show Node Metrics
```bash
kubectl top nodes
```{{exec}}

#### Show Metrics for a Control Plane Node
```bash
kubectl top nodes controlplane
```{{exec}}

#### Show Metrics for a node01 Node
```bash
kubectl top nodes node01
```{{exec}}

</details>