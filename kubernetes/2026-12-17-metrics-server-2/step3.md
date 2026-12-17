# step 3: sort metrics by CPU or Memory

```bash
# get the pod in the cluster
k get pod
```{{exec}}

```bash
# sort the metrics of all nodes in the cluster by CPU
k top po --sort-by=cpu
```{{exec}}

```bash
# sort the metrics of all nodes in the cluster by memory
k top po --sort-by=memory
```{{exec}}

```bash
# show the pod and container metrics for the pod named `php-apache`, sorted by memory
k top po php-apache --containers --sort-by=memory
```{{exec}}