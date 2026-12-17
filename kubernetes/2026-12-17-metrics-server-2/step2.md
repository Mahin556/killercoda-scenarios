# step 2: get pods and containers metrics

```bash
# get the pod in the cluster
k get pod
```{{exec}}

```bash
# show the metrics of all nodes in the cluster
k top pods
```{{exec}}

```bash
# show the metrics for a specific pods
k top pods php-apache
k top pods emptydir-simple
k top pods pod-hostpath
```{{exec}}

```bash
# show the metrics for the node named node01
k top pods --containers emptydir-simple
```{{exec}}