# Security & Audit Platform

A centralized observability and security auditing platform designed for organization-wide visibility and protection.

## 🚀 Features

### 1. Centralized Logging (Loki Stack)
*   **Aggregation**: Uses **Promtail** to scrape logs from all Kubernetes pods and ship them to **Grafana Loki**.
*   **Efficiency**: Loki's "labels-only" indexing keeps storage costs low while allowing fast queries.
*   **Retention**: Logs are backed by **Amazon S3** with lifecycle policies for 365-day retention.

### 2. Security Shield (WAF)
*   **AWS WAF**: Implements a Web ACL with:
    *   **Common Rule Set**: Protection against SQLi, XSS, and LFI.
    *   **IP-based Rate Limiting**: Prevents brute-force and DDoS attacks.
    *   **Traffic Visibility**: Full logging of allowed/blocked requests.

### 3. Infrastructure Auditing & Threat Detection
*   **VPC Flow Logs**: Captures all IP traffic within the network for forensic analysis.
*   **AWS GuardDuty**: Intelligent threat detection that monitors for suspicious activity (e.g., crypto-mining, IAM credential exfiltration).
*   **S3 Archiving**: Long-term storage of audit trails in encrypted S3 buckets with Glacier transition rules.

## 🛠 Project Structure

*   `/terraform`: Infrastructure as Code for S3, WAF, and GuardDuty.
*   `/kubernetes`: ConfigMaps and manifests for log shipping agents.
*   `/dashboards`: Pre-configured Grafana dashboards for security monitoring.

## 🛡 Security & Compliance Standards

1.  **Immutability**: Once logs are shipped to S3, they cannot be modified by application-level accounts.
2.  **Encryption**: All logs are encrypted at rest using AES-256 and in transit via TLS.
3.  **Principle of Least Privilege**: Access to the Loki/Grafana dashboard should be restricted via SSO/OIDC.

---
*Built for the Tech Lead portfolio. Focuses on Resiliency, Compliance, and Security.*
