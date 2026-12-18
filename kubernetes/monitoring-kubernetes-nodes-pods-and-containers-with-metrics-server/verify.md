### Why `kubectl top` Fails Immediately After Installation

When the lab environment initializes, a startup script deploys **Metrics Server** into the `kube-system` namespace.

However, Metrics Server needs some time to start, register the Metrics API, and complete its initial 15-second metrics collection cycle.

If you execute `kubectl top nodes`{{exec}} before Metrics Server is fully operational, Kubernetes may return the following error:

```text
root@controlplane:~$ kubectl top nodes
error: Metrics API not available
```

This is expected during the initial startup period.

### Step 1: Verify Metrics Server Pod Status

Check the Pods running in the `kube-system` namespace:

```bash
kubectl get pods -n kube-system
```{{exec}}

Make sure the `metrics-server` Pod shows:

- `READY`: `1/1`
- `STATUS`: `Running`

### Step 2: Verify Metrics API Availability

Metrics Server exposes resource metrics through the aggregated Kubernetes API.

Check whether the Metrics API is registered and available:

```bash
kubectl get apiservice v1beta1.metrics.k8s.io
```{{exec}}

Verify that the `AVAILABLE` column reports `True`.

### Step 3: Confirm Metrics Server Is Ready

Once Metrics Server is operational, its Pod should appear similar to the following example:

```text
NAME                                   READY   STATUS    RESTARTS      AGE
cilium-dvb5n                           1/1     Running   2 (18m ago)   11d
cilium-envoy-q88nx                     1/1     Running   1 (18m ago)   11d
cilium-envoy-v249k                     1/1     Running   2 (18m ago)   11d
cilium-operator-95cb869cd-w787h        1/1     Running   5 (18m ago)   11d
cilium-qqwbj                           1/1     Running   1 (18m ago)   11d
coredns-854c976c6-fjhtn                1/1     Running   1 (18m ago)   11d
coredns-854c976c6-s6jjg                1/1     Running   1 (18m ago)   11d
etcd-controlplane                      1/1     Running   2 (18m ago)   11d
kube-apiserver-controlplane            1/1     Running   2 (18m ago)   11d
kube-controller-manager-controlplane   1/1     Running   4 (18m ago)   11d
kube-scheduler-controlplane            1/1     Running   4 (18m ago)   11d
metrics-server-5474c98668-xk4nz        1/1     Running   0             51s
```

### Step 4: Retrieve Node Resource Metrics

After confirming that the Metrics API is available, run the following command again:

```bash
kubectl top nodes
```{{exec}}

You should now see live CPU and memory usage across your Kubernetes nodes:

```text
NAME           CPU(cores)   CPU(%)   MEMORY(bytes)   MEMORY(%)
controlplane   223m         22%      1501Mi          69%
node01         537m         53%      954Mi           52%
```

The output provides the following information:

- **CPU(cores):** CPU usage in millicores.
- **CPU(%):** CPU utilization as a percentage of the node's allocatable CPU.
- **MEMORY(bytes):** Current memory usage.
- **MEMORY(%):** Memory utilization as a percentage of the node's allocatable memory.

### Step 5: Verify Sample Pods

Finally, verify that the three sample Pods are running in the `default` namespace:

```bash
kubectl get pods -n default
```{{exec}}

### Conclusion

Metrics Server must be running and the aggregated Metrics API must be available before `kubectl top` can retrieve resource usage information.

If the API is not available immediately after installation, allow the initial startup and metrics collection to complete, then retry the command.

**Great!** You are now ready to monitor CPU and memory utilization across your Kubernetes cluster using `kubectl top`.