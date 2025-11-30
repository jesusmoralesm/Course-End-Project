#!/bin/sh

kubectl apply -f https://raw.githubusercontent.com/kubernetes/dashboard/v2.7.0/aio/deploy/recommended.yaml

sleep 10

kubectl apply -f dashboard.yaml

kubectl get svc -n kubernetes-dashboard

# TODO: Goto https://public_mamnager_ip:$NODE_PORT_NUM   )** does not work with just http)
#       accept self-signed security certificate
#

# create admin-user ServiceAccount, so Kubernetes cannot generate a token for it.
kubectl apply -f dashboard-admin-user.yaml

# Verify the ServiceAccount Exists
kubectl get sa -n kubernetes-dashboard

