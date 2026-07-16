# 📈 Azure Crypto Data Lakehouse: Real-Time & Batch Analytics Platform

![Azure](https://img.shields.io/badge/Azure-0089D6?style=for-the-badge&logo=microsoft-azure&logoColor=white)
![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=for-the-badge&logo=databricks&logoColor=white)
![dbt](https://img.shields.io/badge/dbt-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
![Apache Spark](https://img.shields.io/badge/Apache_Spark-E25A1C?style=for-the-badge&logo=apache-spark&logoColor=white)
![Kafka](https://img.shields.io/badge/Kafka-231F20?style=for-the-badge&logo=apache-kafka&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)

A production-grade, end-to-end data engineering pipeline designed to ingest, process, and model high-velocity cryptocurrency market data. Built with a focus on scalable cloud architecture, cost optimization, and enterprise-level data quality.

---

## 🎯 Problem Statement
Cryptocurrency markets are highly volatile and operate 24/7. Analyzing this data requires handling massive, unpredictable spikes in real-time trade volumes while simultaneously integrating scheduled batch data (e.g., Fear & Greed indices, daily market caps). 

Traditional direct-to-database ingestion fails under high-velocity streaming, leading to data loss, system crashes, and bloated compute costs. Furthermore, raw financial data requires rigorous quality testing before it can be trusted for business intelligence and algorithmic modeling.

## 💡 The Solution
This project implements a decoupled **Lakehouse Architecture** on Microsoft Azure, utilizing the Medallion framework (Bronze, Silver, Gold). 

By leveraging **Azure Event Hub (Kafka API)** as a high-throughput shock absorber, the architecture completely isolates the data producers (Binance WebSockets) from the consumers. Storage is kept cost-effective by utilizing **Azure Data Lake Storage Gen2 (ADLS)** for raw and processed files, while **Azure Databricks** combined with **dbt** handles the complex relational modeling, delivering sub-second query performance for the final BI dashboards.

---

## 🏗️ Architecture Overview

![Architecture Diagram](./imgs/Azure.drawio.png)

### 1. Ingestion Layer (The "Shock Absorber")
*   **Real-Time Streaming:** Binance WebSockets stream live market ticks directly into **Azure Event Hub**. Event Hub acts as a Kafka-compatible buffer, preventing data loss during extreme market volatility.
*   **Batch Processing:** **dltHub** orchestrates scheduled API pulls from REST APIs (Binance, CoinGecko) directly into the Data Lake.

### 2. Storage & Compute Layer (Hybrid Approach)
*   **ADLS Gen2 (File State):** Maintains purely low-cost storage with strict `/raw` (Bronze) and `/processed` (Silver) container boundaries.
*   **External Apache Spark Job:** Reads from the `/raw` container, performs initial structural parsing and data cleaning, and writes optimized Parquet/Delta files back to the `/processed` container.

### 3. Relational Modeling & Transformation (Databricks + dbt)
The Medallion architecture is fully realized inside the **Azure Databricks Lakehouse** using **dbt**:
*   **Bronze (`crypto_raw`):** External tables registered over the processed data lake files.
*   **Silver (`crypto_staging`):** dbt models for deduplication, casting, and business logic application.
*   **Gold (`crypto_mart`):** Highly aggregated, analytics-ready tables optimized for dashboard consumption.

### 4. Data Quality Gate
*   **Bruin** is integrated post-transformation to run strict data quality checks and financial constraints on the Gold tables before they are exposed to the BI layer.

---

## 📊 Business Intelligence & Cost Optimization

![Databricks Dashboard](./imgs/Dashboard.png)

The final consumption layer is built natively using **Databricks Dashboards**. 

**Key Optimization Implementations:**
*   **Shared Data Permissions:** Configured to seamlessly share insights with stakeholders without requiring underlying Databricks workspace access.
*   **Compute Efficiency:** The dashboard utilizes an explicit **"Apply Button"** for multi-filter selection, preventing redundant SQL Warehouse compute triggers on every user click.
*   **On-Demand Refresh:** Scheduled auto-refresh is disabled in favor of manual refreshes to strictly control Azure cluster uptime and billing.

---

## 🚀 How to Run Locally

### Prerequisites
*   Docker & Docker Compose
*   Azure Account (ADLS Gen2, Event Hub)
*   Databricks Workspace (SQL Warehouse active)
*   Kestra (for orchestration)

### Setup Steps

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/itsSaifullahkhan/azure-crypto-data-platform.git](https://github.com/itsSaifullahkhan/azure-crypto-data-platform.git)
   cd azure-crypto-data-platform
