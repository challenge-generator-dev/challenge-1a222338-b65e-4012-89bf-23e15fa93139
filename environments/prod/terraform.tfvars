aws_region   = "us-east-1"
environment  = "prod"
service_name = "notifications"

vpc_cidr              = "10.40.0.0/16"
availability_zone_count = 3
availability_zones      = ["us-east-1a", "us-east-1b", "us-east-1c"]
private_subnet_newbits  = 4

alb_ingress_cidr_blocks = ["10.40.0.0/16"]
alb_listener_port       = 443
application_port        = 8080

# Sustituir esta AMI de ejemplo por una imagen aprobada para la cuenta de producción.
ami_id              = "ami-0fedcba9876543210"
instance_type       = "m6i.large"
instance_count      = 3
root_volume_size_gib = 50
root_volume_type    = "gp3"

health_check_path               = "/health"
health_check_interval           = 15
health_check_timeout            = 5
health_check_healthy_threshold  = 2
health_check_unhealthy_threshold = 3
deregistration_delay            = 60
alb_idle_timeout                = 120

# Sustituir la cuenta y el identificador por los del certificado ACM real.
certificate_arn = "arn:aws:acm:us-east-1:210987654321:certificate/11111111-2222-3333-4444-555555555555"
ssl_policy      = "ELBSecurityPolicy-TLS13-1-2-2021-06"

tags = {
  Owner              = "platform-team"
  CostCenter         = "CC-2040"
  DataClassification = "confidential"
  Purpose            = "notifications-production"
}