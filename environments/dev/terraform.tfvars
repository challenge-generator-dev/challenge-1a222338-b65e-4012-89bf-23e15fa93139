aws_region   = "us-east-1"
environment  = "dev"
service_name = "notifications"

vpc_cidr              = "10.20.0.0/16"
availability_zone_count = 2
availability_zones      = []
private_subnet_newbits  = 4

alb_ingress_cidr_blocks = ["10.20.0.0/16"]
alb_listener_port       = 443
application_port        = 8080

# Sustituir esta AMI de ejemplo por una imagen aprobada para la cuenta de desarrollo.
ami_id              = "ami-0123456789abcdef0"
instance_type       = "t3.small"
instance_count      = 2
root_volume_size_gib = 20
root_volume_type    = "gp3"

health_check_path               = "/health"
health_check_interval           = 30
health_check_timeout            = 5
health_check_healthy_threshold  = 2
health_check_unhealthy_threshold = 3
deregistration_delay            = 30
alb_idle_timeout                = 60

# Sustituir la cuenta y el identificador por los del certificado ACM real.
certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/00000000-0000-0000-0000-000000000000"
ssl_policy      = "ELBSecurityPolicy-TLS13-1-2-2021-06"

tags = {
  Owner              = "platform-team"
  CostCenter         = "CC-1020"
  DataClassification = "internal"
  Purpose            = "notifications-development"
}