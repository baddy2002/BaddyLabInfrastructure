
# ============== NAMESPACE ===================
resource "kubernetes_namespace" "baddy_ns" {
  metadata {
    name = "rust-app-lab"
  }
}

# ============== DEPLOYMENTS ===================
resource "kubernetes_deployment" "rust_app" {
  metadata {
    name      = "rust-backend"
    namespace = kubernetes_namespace.baddy_ns.metadata[0].name
  }
  spec {
    replicas = 2 # Scaling orizzontale!
    selector {
      match_labels = { app = "rust-api" }
    }
    template {
      metadata {
        labels = { app = "rust-api" }
      }
      spec {
        container {
          image = "nginx:latest" # Per ora usiamo nginx come test
          name  = "rust-container"
          port { container_port = 8080 }
        }
      }
    }
  }
}


# ============== SERVICES ===================
resource "kubernetes_service" "rust_service" {
  metadata {
    name      = "rust-service"
    namespace = kubernetes_namespace.baddy_ns.metadata[0].name
  }
  spec {
    selector = { app = "rust-api" }
    port {
      port        = 80
      target_port = 8080
      name        = "grpc" # Fondamentale per gRPC
    }
    type = "ClusterIP"
  }
}