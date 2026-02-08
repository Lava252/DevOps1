module "network" {
  source               = "/home/lava/devops-projects/Reddit-Clone-End-to-End-DevSecOps-Platform/infra/modules/network"
  vpc_cidr             = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.10.0/24", "10.0.20.0/24"]
  private_subnet_cidrs = ["10.0.30.0/24", "10.0.40.0/24"]
  availability_zones   = ["us-east-1a", "us-east-1b"]

}

module "security" {
  source = "/home/lava/devops-projects/Reddit-Clone-End-to-End-DevSecOps-Platform/infra/modules/security"
  vpc_id = module.network.vpc_id
}

module "rds" {
  source            = "/home/lava/devops-projects/Reddit-Clone-End-to-End-DevSecOps-Platform/infra/modules/rds"
  security_group_id = module.security.sg_id
  subnet_ids        = module.network.private_subnet_ids

}
module "eks_nodegroup" {
  source = "/home/lava/devops-projects/Reddit-Clone-End-to-End-DevSecOps-Platform/infra/modules/eks-nodegroup"

  cluster_name = module.eks.cluster_name
  subnet_ids   = module.network.private_subnet_ids
  desired_size = 2
  min_size     = 1
  max_size     = 3
}
module "eks" {
  source = "/home/lava/devops-projects/Reddit-Clone-End-to-End-DevSecOps-Platform/infra/modules/eks"

  cluster_name = var.cluster_name
  subnet_ids   = module.network.private_subnet_ids

}

