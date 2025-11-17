echo "----- CARGAR DEPLOYEMNT -----"
kubectl apply -f ../deployments/deployment.yaml

echo "----- CARGAR SERVICE -----"
kubectl apply -f ../services/service.yaml

echo "----- CARGAR HPA -----"
kubectl apply -f ../HPA/HPA.yaml

echo "------ CARGAR Ingress -----"
kubectl apply -f ../ingress/ingress.yaml

echo "----- VERIFICAR RECURSOS CREADOS -----"
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get hpa
kubectl get ingress

echo "----- FIN DEL SCRIPT -----"