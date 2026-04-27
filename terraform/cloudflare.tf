resource "cloudflare_tunnel" "home_tunnel" {
  account_id = var.cloudflare_account_id
  name       = "pentium_tunnel"
  secret     = var.tunnel_secret
}

resource "cloudflare_tunnel_config" "home_tunnel_cfg" {
  account_id = var.cloudflare_account_id
  tunnel_id  = cloudflare_tunnel.home_tunnel.id
  config {
    ingress_rule {
      hostname = "api.iltuodominio.com"
      service  = "http://rust-service.rust-app-lab.svc.cluster.local:80"
    }
    ingress_rule {
      service = "http_status:404"
    }
  }
}