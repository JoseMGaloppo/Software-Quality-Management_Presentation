echo "----- BORRAR DEPLOYMENT CARGADO EN MINIKUBE -----"
kubectl delete -f ../deployments/deployment.yaml

echo "----- BORRAR SERVICE CARGADO EN MINIKUBE -----"
kubectl delete -f ../services/service.yaml

echo "----- BORRAR HPA CARGADO EN MINIKUBE -----"
kubectl delete -f ../HPA/HPA.yaml

echo "------ BORRAR Ingress CARGADO EN MINIKUBE -----"
kubectl delete -f ../ingress/ingress.yaml

echo "----- VERIFICAR RECURSOS BORRADOS -----"
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get hpa
kubectl get ingress

echo "----- FIN DEL SCRIPT -----"
