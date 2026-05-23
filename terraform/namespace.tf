resource "kubernetes_namespace" "inventario" {

  metadata {
    name = var.namespace
  }

}