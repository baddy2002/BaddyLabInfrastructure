resource "kubernetes_persistent_volume_claim" "db_data" {
  metadata {
    name      = "database-pvc"
    namespace = kubernetes_namespace.baddy_ns.metadata[0].name
  }
  spec {
    access_modes = ["ReadWriteOnce"]
    resources {
      requests = {
        storage = "2Gi" # Più che sufficienti per SQLite/Postgres
      }
    }
  }
}