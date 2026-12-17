# step 1: get nodes metrics

```bash
# get the name of the second node in the cluster
k get nodes
```{{exec}}

```bash
# show the metrics of all nodes in the cluster
k top nodes
```{{exec}}

```bash
# show the metrics for the node named node01
k top nodes node01
```{{exec}}