
kubectl delete secret gitea-key

kubectl create secret docker-registry gitea-key \
  --docker-server=192.168.0.10:3000 \
  --docker-username=<username> \
  --docker-password=<password> 

#  --docker-email=<your-email>


