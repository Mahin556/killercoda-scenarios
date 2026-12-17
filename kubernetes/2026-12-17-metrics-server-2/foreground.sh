echo "Installing Metrics Server..."

kubectl wait --for=condition=available --timeout=60s deployment/metrics-server -n kube-system && echo "Metrics Server is running."
kubectl wait --for=condition=available --timeout=60s deployment/php-apache && echo "php-apache deployment is running."
kubectl wait --for=condition=available --timeout=60s deployment/emptydir-simple && echo "emptydir-simple deployment is running."
kubectl wait --for=condition=available --timeout=60s deployment/pod-hostpath && echo "pod-hostpath deployment is running."
