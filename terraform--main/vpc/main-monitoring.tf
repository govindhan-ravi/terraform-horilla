# Datasource: EKS Cluster
data "aws_eks_cluster" "cluster" {
  name = aws_eks_cluster.this.name
}

# Datasource: EKS Cluster Auth
data "aws_eks_cluster_auth" "cluster" {
  name = aws_eks_cluster.this.name
}

# Provider: Kubernetes
provider "kubernetes" {
  host                   = data.aws_eks_cluster.cluster.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

# Provider: Helm
# Using '=' for the kubernetes argument as requested by the terraform error.
provider "helm" {
  kubernetes = {
    host                   = data.aws_eks_cluster.cluster.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

# Helm Release: Kube Prometheus Stack
resource "helm_release" "prometheus_stack" {
  name       = "kube-prometheus-stack"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = "monitoring"
  create_namespace = true

  set = [{
    name  = "grafana.service.type"
    value = "LoadBalancer"
  },
  {
    name  = "prometheus.prometheusSpec.podMonitorSelectorNilUsesHelmValues"
    value = "false"
  },
  {
    name  = "prometheus.prometheusSpec.serviceMonitorSelectorNilUsesHelmValues"
    value = "false"
  }]

  depends_on = [aws_eks_node_group.this]
}
