# # 1. Pod Identity agent - pods ki IAM role ivvadaniki
# resource "aws_eks_addon" "pod_identity" {
#   cluster_name = aws_eks_cluster.main.name
#   addon_name   = "eks-pod-identity-agent"
#   depends_on   = [aws_eks_node_group.example]
# }
#
# # 2. EBS CSI controller kosam separate IAM role
# resource "aws_iam_role" "ebs_csi" {
#   name = "${var.env}-ebs-csi-role"
#   assume_role_policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [{
#       Effect    = "Allow"
#       Principal = { Service = "pods.eks.amazonaws.com" }
#       Action    = ["sts:AssumeRole", "sts:TagSession"]
#     }]
#   })
# }
#
# resource "aws_iam_role_policy_attachment" "ebs_csi" {
#   role       = aws_iam_role.ebs_csi.name
#   policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
# }
#
# # 3. Ee role ni controller service account ki link cheyyadam
# resource "aws_eks_pod_identity_association" "ebs_csi" {
#   cluster_name    = aws_eks_cluster.main.name
#   namespace       = "kube-system"
#   service_account = "ebs-csi-controller-sa"
#   role_arn        = aws_iam_role.ebs_csi.arn
# }
#
# # 4. EBS CSI driver add-on (ippudu Terraform lo)
# resource "aws_eks_addon" "ebs_csi" {
#   cluster_name = aws_eks_cluster.main.name
#   addon_name   = "aws-ebs-csi-driver"
#   depends_on = [
#     aws_eks_addon.pod_identity,
#     aws_eks_pod_identity_association.ebs_csi
#   ]
# }