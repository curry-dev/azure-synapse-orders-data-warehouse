# Azure Synapse Orders Data Warehouse

![Azure](https://img.shields.io/badge/Azure-0078D4?style=flat-square) ![Synapse](https://img.shields.io/badge/Synapse_Analytics-0078D4?style=flat-square) ![SQL](https://img.shields.io/badge/SQL-475569?style=flat-square) ![Parquet](https://img.shields.io/badge/Parquet-50ABF1?style=flat-square)

I wanted to explore how much of a data warehouse pipeline I could build inside Synapse without writing Spark notebooks. I used two batches of order data to work through CSV ingestion, Parquet storage and visual transformations with Mapping Data Flows.

## Architecture

```mermaid
flowchart LR
 A[Order CSV files] --> B[Synapse Copy activity]
 B --> C[Bronze Parquet]
 C --> D[Mapping Data Flow]
 D --> E[Silver Parquet]
 E -. planned .-> F[SalesDW Gold]
```

## Data flow

![Synapse Mapping Data Flow](screenshots/mapping-data-flow.png)

The flow reads Bronze Parquet, filters on UnitPrice, derives email-domain fields and writes 16 columns to Silver. The filter is named `filterLessthan100`; the exact expression is not visible, so I use `UnitPrice < 100` as a reconstruction in the setup guide.

## Data

The two CSV batches contain 8 and 2 orders respectively. Each row represents an order with customer, product, region, quantity and price information. The email addresses use example.com. I keep the source files unchanged.

## Running the project

Follow [the setup guide](docs/setup.md) to configure the linked service, datasets and pipelines. The [SQL examples](sql/analytics.sql) show how to query the Bronze data with serverless SQL. The Gold warehouse is a proposed next step, described in [the model design](docs/gold-model.md).

## What I would improve

I would parameterize batch paths, add row-count and amount reconciliation, and separate rejected records from valid orders. For Gold, I would load dimensions before facts and use OrderID to make retries safe. The setup and SQL examples are not live-tested; deployable Synapse exports are not included.
