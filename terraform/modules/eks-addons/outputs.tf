# =============================================================================
# EKS Add-ons Module Outputs
# =============================================================================

# ALB Controller Outputs
output "alb_controller_role_arn" {
  description = "IAM role ARN for AWS Load Balancer Controller"
  value       = aws_iam_role.alb_controller.arn
}

output "alb_controller_service_account" {
  description = "Name of the ALB Controller service account"
  value       = kubernetes_service_account.alb_controller.metadata[0].name
}

# Cluster Autoscaler Outputs
output "cluster_autoscaler_role_arn" {
  description = "IAM role ARN for Cluster Autoscaler"
  value       = aws_iam_role.cluster_autoscaler.arn
}

output "cluster_autoscaler_service_account" {
  description = "Name of the Cluster Autoscaler service account"
  value       = kubernetes_service_account.cluster_autoscaler.metadata[0].name
}
