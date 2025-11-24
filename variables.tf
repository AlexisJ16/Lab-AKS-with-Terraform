variable "resource_group_name" {
  description = "Nombre del grupo de recursos de Azure"
  type        = string
  default     = "rg-aks-lab"
}

variable "location" {
  description = "Ubicación de Azure donde se desplegarán los recursos"
  type        = string
  default     = "eastus"
}

variable "cluster_name" {
  description = "Nombre del cluster de AKS"
  type        = string
  default     = "aks-lab-cluster"
}

variable "dns_prefix" {
  description = "Prefijo DNS para el cluster de AKS"
  type        = string
  default     = "akslabcluster"
}

variable "node_count" {
  description = "Número de nodos en el cluster"
  type        = number
  default     = 1
}

variable "vm_size" {
  description = "Tamaño de las máquinas virtuales para los nodos"
  type        = string
  default     = "Standard_B2s"
}

variable "kubernetes_version" {
  description = "Versión de Kubernetes a usar"
  type        = string
  default     = "1.28"
}
