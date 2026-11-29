# 🌱 AgriEdge – Salesforce Order Management System

A Salesforce-based Order Management System designed to manage customer orders, order items, inventory, shipments, and payment statuses in one centralized platform.
## 📄 Project Documentation

[View AgriEdge Project Documentation](https://docs.google.com/document/d/1zWg5XH5_jMeyZ8d3IQqJSI8cju37Y0Sm/preview)
## 📄 Project Demonstration Video
[View AgriEdge Project Demonstartion video](https://drive.google.com/file/d/11a9nI-2LtbdJ7H4yOebdp-JGEZmmOLeM/view?usp=sharing)
## 📌 Project Overview

**AgriEdge** is a Salesforce application developed to simplify and organize order management operations. It uses Salesforce custom objects, Apex classes, triggers, and Flows to automate business processes and maintain consistency across order-related records.

The system helps manage the order lifecycle, monitor inventory, track shipments, and automate related tasks.

## 🎯 Objectives

- Simplify order management operations.
- Maintain organized customer order records.
- Manage inventory and stock information.
- Track order items and shipment details.
- Automate order-related business processes.
- Improve data consistency using Apex and Salesforce automation.

## ✨ Key Features

- **Order Management:** Create and manage customer orders.
- **Order Item Management:** Maintain product quantities, unit prices, and total prices.
- **Inventory Management:** Track stock quantities, reorder levels, and stock status.
- **Shipment Management:** Maintain carrier, tracking number, and shipment status.
- **Payment Status Tracking:** Manage payment-related information.
- **Automation:** Use Apex triggers and Salesforce Flows to automate business operations.
- **Validation Rules:** Apply business rules to help maintain data accuracy.
- **Task Automation:** Create tasks through Salesforce Flow automation.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce Platform | Application development |
| Apex | Server-side business logic |
| Apex Triggers | Record-based automation |
| Salesforce Flows | Workflow automation |
| SOQL | Salesforce data querying |
| Custom Objects | Data management |
| XML | Salesforce metadata |
| Salesforce CLI | Metadata retrieval and deployment |
| Git & GitHub | Version control and source code management |

## 🏗️ Salesforce Components

### Apex Classes

- `AgriEdgeOrderShipmentHelper`
- `AgriEdgeOrderTests`
- `AgriEdgeOrderTriggerHelper`
- `OrderEmailSender`
- `OrderStatusUpdater`
- `OrderTaskCreator`
- `OrderTotalUpdater`

### Apex Triggers

- `AgriEdgeOrderTrigger`
- `OrderItemTrigger`
- `OrderPaymentStatusTriggers`

### Custom Objects

- `AgriEdge_Order__c`
- `AgriEdge_OrderItem__c`
- `AgriEdge_Inventory__c`
- `AgriEdge_Shipment__c`

### Salesforce Flows

- `Order_Task_Creator`
- `Order_Task_Creator_Flow`

### Additional Components

- Custom fields
- Validation rules
- Custom list views

## 📂 Project Structure

```text
agriedge/
│
├── config/
│   └── project-scratch-def.json
│
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── flows/
│           ├── objects/
│           └── triggers/
│
├── manifest/
│   └── package.xml
│
├── .forceignore
├── .gitignore
├── README.md
└── sfdx-project.json
```

## ⚙️ Installation and Setup

### Prerequisites

- Salesforce Developer Edition account
- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/CHENNAM-BHAVYA/SALESFORCE-DRIVE-ORDER-MANAGEMENT-AGRIEDGE-.git
```

### Step 2: Open the Project

```bash
cd SALESFORCE-DRIVE-ORDER-MANAGEMENT-AGRIEDGE-
```

Open the project folder in Visual Studio Code.

### Step 3: Authorize Your Salesforce Org

```bash
sf org login web --alias AgriEdgeOrg --instance-url https://login.salesforce.com
```

Sign in using your Salesforce Developer Edition account.

### Step 4: Deploy the Metadata

To deploy the Salesforce source code:

```bash
sf project deploy start --source-dir force-app --target-org AgriEdgeOrg
```

To deploy using the package manifest:

```bash
sf project deploy start --manifest manifest/package.xml --target-org AgriEdgeOrg
```

**Note:** Review the metadata and org dependencies before deployment. Some components may require additional configuration or supporting records.

## 🧪 Testing

The project includes an Apex test class:

- `AgriEdgeOrderTests`

Run Apex tests using Salesforce CLI:

```bash
sf apex run test --target-org AgriEdgeOrg --result-format human
```

Review the test results in the terminal or Salesforce Setup.

## 🚀 Future Enhancements

- Improve reporting and dashboards.
- Enhance inventory monitoring and stock alerts.
- Extend shipment tracking capabilities.
- Add further automation for order processing.
- Improve application usability and user experience.

## 👩‍💻 Developer

**CHENNAM BHAVYA**

B.Tech – Computer Science and Engineering (AI & ML)

GitHub: [CHENNAM-BHAVYA](https://github.com/CHENNAM-BHAVYA)

## 📌 Repository

[AgriEdge – Salesforce Order Management System](https://github.com/CHENNAM-BHAVYA/SALESFORCE-DRIVE-ORDER-MANAGEMENT-AGRIEDGE-)

---

⭐ If you find this project interesting, feel free to explore the repository!
