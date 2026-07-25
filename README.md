# Acme 03 Terraform Static Website

## Overview

This project deploys the public marketing website for **Acme Analytics** using AWS and Terraform.

The website is hosted on Amazon S3 and distributed globally through Amazon CloudFront, providing a secure, highly available, and low-cost hosting solution.

The infrastructure supports HTTPS, origin protection, and scalable content delivery.

---

## Business Scenario

Acme Analytics is preparing for its public launch.

The marketing team needs a secure website where potential customers can learn about the company's products and services.

Requirements include:

* Global availability
* HTTPS
* Low operating cost
* Automatic scalability
* Infrastructure as Code

---

## Features

* Creates an S3 bucket
* Enables static website hosting
* Creates a CloudFront distribution
* Configures HTTPS
* Uses Origin Access Control (or Origin Access Identity)
* Enables bucket versioning
* Blocks unnecessary public access
* Creates DNS records (optional)

---

## AWS Architecture

Users

↓

CloudFront

↓

Amazon S3

---

## Project Structure

```text
.
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── website/
│   ├── index.html
│   ├── styles.css
│   └── assets/
└── README.md
```

---

## How It Works

Terraform:

1. Creates an S3 bucket.
2. Uploads website files.
3. Enables versioning.
4. Creates a CloudFront distribution.
5. Restricts direct bucket access.
6. Serves the website through CloudFront.

---

## Prerequisites

* AWS Account
* Terraform
* AWS CLI configured

---

## Usage

Initialize

```bash
terraform init
```

Plan

```bash
terraform plan
```

Deploy

```bash
terraform apply
```

Destroy

```bash
terraform destroy
```

---

## Skills Demonstrated

* Terraform
* Amazon S3
* CloudFront
* Static Website Hosting
* CDN
* HTTPS
* Versioning
* Infrastructure as Code

---

## Security Considerations

* CloudFront serves all traffic over HTTPS
* Bucket versioning enabled
* Public bucket access minimized
* Website content served through CloudFront instead of directly from S3

---

## Future Improvements

* Route53 custom domain
* ACM certificate automation
* CI/CD deployment
* WAF integration
* CloudFront cache optimization

---

## Learning Objectives

* Host static websites on AWS
* Understand CloudFront distributions
* Learn secure S3 hosting
* Build globally available web infrastructure

---

## Screenshots

Include:

* terraform plan
* terraform apply
* S3 bucket
* CloudFront distribution
* Website homepage
* Bucket versioning
* CloudFront HTTPS configuration

---

## Author

**Kenny Jean-Baptiste**

Part of the **Acme Analytics Terraform Portfolio**, demonstrating secure and scalable website hosting on AWS.

---

## License

This project is licensed under the MIT License.