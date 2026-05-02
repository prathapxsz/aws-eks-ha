Checkout overview architecture diagram in the current folder for better understanding.

Compute and Architecture:
------------------------------------------------
1. A VPC with public and private subnets
    - 2 public subnets
        Public subnets to deploy ALB, NAT Gateway and other public facing resources like Cloudfront etc.
    - 2 private subnets
        Private subnets to deploy EKS nodes and other private resources.

2. An EKS cluster with node group defined with 4 nodes(scalable to 10) in different availability zones.
    - 2 private subnets to deploy 4 EKS worker nodes which are used to deploy workloads.

3. An ALB in front of the EKS cluster deployed with ALB controller. This watches for ingress objects and takes care of creating and managing LB's, Target Groups and Route53 records.

4. A Metrics Server deployed as kubernetes helm chart to provide resource metrics for HPA.

5. Cluster AutoScaler deployed as kubernetes helm chart to kubelet and scale the node group based on the pending pods.

6. A sample nginx application deployed on the EKS cluster with HPA enabled to showcase the scaling of pods which inturn triggers the creation of new nodes in the node group.

Scalability and Strategy:
------------------------------------------------

1. The architecture is designed to be scalable and can handle a large number of pods and nodes.

2. The ALB will distribute the traffic to the pods based on the ingress objects.

3. The Metrics Server will provide resource metrics for HPA to scale the pods. Based on the metrics, the HPA will scale the pods up or down.

4. The Cluster AutoScaler will scale the node group based on the pending pods and the node group will be scaled up or down based on the resource utilization. 
    - Cluster Autoscaler will watch API for pods in Pending State. When pods are in pending state due to insufficient resources, It scaled the nodes based on ASG capacity.
    - If any kubelet reports resource utilization less than 50% for more than 10 mins, cluster autoscaler will relocate the pods to different nodes and scale down the node.

5. The PDB defined for the application pod will make sure that the defined number of pods are always running and the cluster autoscaler will not scale down the nodes if it violates the PDB.

Note: If we feel that the nodes scaling is slow and is impacting the users, then we can further use Karpenter for scaling nodes in the cluster. 

Security and Networking:
------------------------------------------------

1. The VPC is designed to have public and private subnets to ensure that the resources are secure and isolated.

2. The EKS cluster is deployed with private subnets to ensure that the workloads are secure and isolated.

3. The ALB is deployed with public subnets to ensure that the resources are accessible from the internet.

4. Optimized the Security Groups to allow only necessary traffic.

5. Using IAM roles for service accounts (IRSA) to provide fine-grained access control to the EKS cluster.

    Improvements:
    -------------
    - We can use the cloudfront distribution to cache the static content and reduce the load on the ALB. This will increase user performance and have some security features like DDoS protection, rate limiting etc.

    - We can use the WAF to protect the ALB from common web exploits.

Reliability and Observability:
------------------------------------------------

1. The architecture is designed to be reliable and can handle AZ failures as the workloads are spread across multiple AZs.

2. Bad deployments can be rolled back using the blue-green deployment strategy. Due to PDB, the bad deployment will not be deployed on all applications at once.

3. The architecture is designed to be observable and can provide insights into the performance and health of the applications.

Operations:
------------------------------------------------

Few improvements can be added based on the requirements and application needs/behaviour.
    - Centralized logging and alerting need to be implemented.
    - Scheduling terraform plan in CI to detect drift and prevent unexpected changes.
    - Adding application liveness probes to ensure the applications are running properly.

Dividing the responsibilities:
-------------------------------------------------
1. Senior engineer takes care of the architecture, security, design and tooling(introducing new tooling and practices).

2. Two Juniors should be responsible to implement the architecture
    - One junior should be responsible for the infrastructure and networking(Terraform, Infrastructure and platform)
    - Other junior should be responsible for the applications and deployments(Kubernetes manifests)
