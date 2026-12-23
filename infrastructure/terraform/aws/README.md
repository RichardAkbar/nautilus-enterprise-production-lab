# Terraform AWS starter

Starter ini sengaja tidak menjalankan `apply` otomatis dan belum membuat resource. Tambahkan provider, backend remote state, VPC, subnet, security groups, dan compute sesuai akun sandbox yang kamu miliki.

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
```
Jangan jalankan `apply` sebelum memeriksa biaya, region, IAM permissions, dan resource yang akan dibuat.
