# Install Metrics Server
kubectl apply -f https://raw.githubusercontent.com/Mahin556/killercoda-scenarios/refs/heads/main/kubernetes/monitoring-kubernetes-nodes-pods-and-containers-with-metrics-server/metrics-server-components.yaml

# Create pods
kubectl apply -f -<<'EOF'
apiVersion: v1
kind: Pod
metadata:
  labels:
    run: php-apache
  name: php-apache
spec:
  containers:
  - image: registry.k8s.io/hpa-example
    name: php-apache
    ports:
    - containerPort: 80
    resources:
      limits:
        cpu: 500m
      requests:
        cpu: 200m
  - image: luksa/kubia:qps
    name: nodejs
    ports:
    - containerPort: 8080
EOF

kubectl apply -f -<<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: emptydir-simple
spec:
  containers:
  - image: busybox
    name: container1
    command:
      - sleep
      - "3600"
    volumeMounts:
      - mountPath: /scratch/container2
        name: scratch-vol
  - image: alpine
    name: container2
    command: ['sh', '-c', 'echo I am Container 1; sleep 3600']
    volumeMounts:
      - mountPath: /scratch/containe2
        name: scratch-vol
  volumes:
  - name: scratch-vol
    emptyDir: {}
EOF

kubectl apply -f -<<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: pod-hostpath
spec:
  containers:
  - image: nginx
    name: main
    volumeMounts:
    - mountPath: /scratch
      name: scratch-vol
  volumes:
  - name: scratch-vol
    hostPath:
      path: /data
EOF