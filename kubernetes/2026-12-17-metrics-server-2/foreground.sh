echo "Installing Metrics Server..." && sleep 30s

kubectl wait --for=condition=available --timeout=60s deployment/metrics-server -n kube-system && echo "Metrics Server is running."
kubectl wait --for=condition=available --timeout=60s pod/php-apache && echo "php-apache pod is running."
kubectl wait --for=condition=available --timeout=60s pod/emptydir-simple && echo "emptydir-simple pod is running."
kubectl wait --for=condition=available --timeout=60s pod/pod-hostpath && echo "pod-hostpath pod is running."
