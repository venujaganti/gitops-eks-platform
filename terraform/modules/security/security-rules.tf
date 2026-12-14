
# Worker nodes can communicate with the Kubernetes API.

resource "aws_vpc_security_group_ingress_rule" "cluster_from_nodes" {
  security_group_id = aws_security_group.eks_cluster.id

  referenced_security_group_id = aws_security_group.eks_nodes.id

  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443

  description = "Kubernetes API access from worker nodes."
}

# Control plane can communicate with kubelets.

resource "aws_vpc_security_group_ingress_rule" "nodes_from_cluster" {
  security_group_id = aws_security_group.eks_nodes.id

  referenced_security_group_id = aws_security_group.eks_cluster.id

  ip_protocol = "tcp"
  from_port   = 1025
  to_port     = 65535

  description = "Control plane to worker kubelet communication."
}

# Node-to-node communication.

resource "aws_vpc_security_group_ingress_rule" "nodes_self" {
  security_group_id = aws_security_group.eks_nodes.id

  referenced_security_group_id = aws_security_group.eks_nodes.id

  ip_protocol = "-1"

  description = "Worker node communication."
}

# Cluster outbound traffic.

resource "aws_vpc_security_group_egress_rule" "cluster_outbound" {
  security_group_id = aws_security_group.eks_cluster.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"

  description = "EKS cluster outbound communication."
}

# Worker outbound traffic.

resource "aws_vpc_security_group_egress_rule" "nodes_outbound" {
  security_group_id = aws_security_group.eks_nodes.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"

  description = "Worker node outbound communication."
}
