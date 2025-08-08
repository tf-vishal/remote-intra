# Terraform Remote State with S3 & DynamoDB

This project demonstrates how to configure **remote state** storage in AWS using an **S3 backend** with **DynamoDB locking** to prevent concurrent modifications.

> **Repo:** [https://github.com/tf-vishal/Terraform-practice.git](https://github.com/tf-vishal/Terraform-practice.git)

---

## 🔧 Setup Overview

1. **Create S3 bucket** and **DynamoDB table** for state storage and locking.
2. **Configure Terraform backend** in `terraform.tf` to point to S3 and DynamoDB.
3. **Initialize** and **apply** Terraform in one workspace, then **init** in another to see locking in action.

---

## 📝 Configuration

Add the following backend block to your `terraform.tf` in the repo:

```hcl
terraform {
  backend "s3" {
    bucket         = "<YOUR_UNIQUE_BUCKET_NAME>"
    key            = "path/to/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "<YOUR_LOCK_TABLE>"
    encrypt        = true
  }
}
```

![backend-s3](images/backend-s3.png)

---

## 🚀 Commands

1. **Apply in the main repo** (creates bucket, table, and applies any other resources):

   ```bash
   terraform apply
   ```

2. **Initialize in a second clone** (pulls remote state):

   ```bash
   terraform init
   ```

3. **Verify remote state**:

   * Go to the S3 console → your bucket → path/to/terraform.tfstate
     ![bucket](images/tfstate-file.png)

4. **Test locking**:

   * In one terminal, run:

     ```bash
     terraform apply
     ```
   * In another terminal (or user), run:

     ```bash
     terraform apply
     ```
   * You will see a lock error preventing concurrent state changes.

 ![stoplock](images/stop-lock.png)
---

## 🎯 Key Takeaways

* **Remote state** centralizes your Terraform state file in S3.
* **DynamoDB locking** safeguards against race conditions by locking the state during operations.
* Essential for team workflows and automation pipelines.
* Role of State in Infrastrucute Management
* Secure State Management Best Practices

---

> Built by Ego — DevOps & Terraform enthusiast
