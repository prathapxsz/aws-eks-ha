module "vpc" {
  source = "./modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  private_subnet_cidrs = var.private_subnet_cidrs
  public_subnet_cidrs  = var.public_subnet_cidrs
}

module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
  environment  = var.environment
  cluster_name = var.cluster_name
}

module "eks" {
  source = "./modules/eks"

  project_name       = var.project_name
  environment        = var.environment
  cluster_name       = var.cluster_name
  cluster_version    = var.cluster_version
  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  cluster_role_arn   = module.iam.cluster_role_arn
  node_role_arn      = module.iam.node_role_arn

  depends_on = [module.vpc, module.iam]
}

module "eks_addons" {
  source = "./modules/eks-addons"

  project_name                       = var.project_name
  environment                        = var.environment
  cluster_name                       = var.cluster_name
  cluster_endpoint                   = module.eks.cluster_endpoint
  cluster_certificate_authority_data = module.eks.cluster_certificate_authority_data
  oidc_provider_url                  = module.eks.oidc_provider_url
  oidc_provider_arn                  = module.eks.oidc_provider_arn
  vpc_id                             = module.vpc.vpc_id
  private_subnet_ids                 = module.vpc.private_subnet_ids
  node_security_group_id             = module.eks.node_security_group_id

  depends_on = [module.eks]
}

module "sample_app" {
  source = "./modules/sample-app"

  project_name = var.project_name
  environment  = var.environment
  namespace    = "demo"

  depends_on = [module.eks_addons]
}
