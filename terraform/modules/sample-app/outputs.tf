output "namespace" {
  description = "Namespace where the demo app is deployed"
  value       = kubernetes_namespace.demo.metadata[0].name
}

output "deployment_name" {
  description = "Name of the demo app deployment"
  value       = kubernetes_deployment.demo_app.metadata[0].name
}

output "service_name" {
  description = "Name of the demo app service"
  value       = kubernetes_service.demo_app.metadata[0].name
}

output "hpa_name" {
  description = "Name of the HPA"
  value       = kubernetes_horizontal_pod_autoscaler_v2.demo_app.metadata[0].name
}

output "ingress_name" {
  description = "Name of the Ingress"
  value       = kubernetes_ingress_v1.demo_app.metadata[0].name
}
