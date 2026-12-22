# AI-Powered Customer Enquiry Management & Lead Prioritisation System

An end-to-end AI-powered workflow automation system that captures customer enquiries, classifies them using AI, prioritises leads and automates customer and administrator notifications.

## Project Overview

Businesses receiving a high volume of customer enquiries often struggle to respond promptly, organise customer information and identify time-sensitive requirements.

Manually managing these enquiries can lead to delayed communication, inefficient lead management and missed business opportunities.

This project addresses these challenges through an automated workflow built using n8n, Google Gemini AI and Supabase PostgreSQL.

The system collects customer enquiries, validates and stores the information, uses AI to understand customer requirements and automatically routes notifications based on enquiry priority.

## Key Features

- Automated customer enquiry collection through an online form.
- Webhook-based integration with n8n.
- JavaScript-based data extraction, transformation and validation.
- Structured customer data storage using Supabase PostgreSQL.
- Duplicate submission protection using unique database constraints.
- AI-powered enquiry categorisation using Google Gemini.
- Automatic priority classification: Normal, High and Urgent.
- Customer acknowledgement emails through Gmail.
- Conditional administrator notifications for High and Urgent enquiries.
- Separate error-monitoring workflow using n8n Error Trigger.
- Preservation of original webhook payloads for troubleshooting.

## Technology Stack

| Technology | Purpose |
|---|---|
| Tally | Customer enquiry form |
| n8n | Workflow automation |
| JavaScript | Data transformation and validation |
| Supabase | Backend database platform |
| PostgreSQL | Structured data storage |
| Google Gemini API | AI enquiry classification |
| Gmail | Automated email communication |
| Hoppscotch | API and webhook testing |
| GitHub | Project documentation and version control |

## System Architecture
![System Architecture](docs/system-architecture.png)

```mermaid
flowchart TD
    A[Tally Customer Enquiry Form] --> B[n8n Webhook]
    B --> C[JavaScript Data Transformation]
    C --> D[Supabase PostgreSQL - Insert]
    D --> E[Google Gemini AI Classification]
    E --> F[Supabase PostgreSQL - Update]
    F --> G[Customer Acknowledgement Email]
    G --> H{Priority Assessment}
    H -->|Urgent| I[Urgent Admin Notification]
    H -->|High| J[High Priority Admin Notification]
    H -->|Normal| K[No Admin Alert - End]

    L[n8n Error Trigger Workflow] --> M[Administrator Error Notification]
```

## Workflow Screenshots

### Workflow 01 – Customer Enquiry Intake

![Customer Enquiry Intake](docs/screenshots/workflow-01-customer-enquiry-intake.png)

### Workflow 02 – Error Handler

![Error Handler](docs/screenshots/workflow-02-error-handler.png)

## Sample Email Notifications

### Customer Acknowledgement

![Customer Acknowledgement](docs/screenshots/customer-acknowledgement-email.png)

### Administrator Priority Alert

![Admin Priority Alert](docs/screenshots/admin-priority(Urgent)-alert.png)

![Admin Priority Alert](docs/screenshots/admin-priority(High)-alert.png)

### Error Notification

![Error Notification](docs/screenshots/error-notification-email.png)

## AI Classification Logic

Google Gemini analyses the customer's selected service, expected timeline, enquiry description and reported business impact.

### Enquiry Categories

| Category | Description |
|---|---|
| pricing_enquiry | Pricing, quotations, costs and packages |
| product_service_information | Service features and product information |
| technical_support | Technical issues and troubleshooting |
| general_enquiry | General enquiries |

The system supports an optional secondary category when an enquiry covers multiple topics.

### Priority Classification

| Priority | Description |
|---|---|
| Normal | General enquiries without immediate deadlines or critical operational issues |
| High | Time-sensitive requirements with approaching deadlines |
| Urgent | Critical business disruptions requiring immediate attention |

Priority assessment considers the complete enquiry context rather than relying exclusively on keywords.

## Database Design

The primary PostgreSQL table is `customer_enquiries`.

It stores:

- Customer information.
- Enquiry details.
- Original Tally submission identifier.
- AI-generated categories and priority.
- Classification status and explanation.
- Email delivery and follow-up information.
- Original webhook payload.
- Creation and modification timestamps.

A unique constraint on the Tally submission identifier helps prevent duplicate records from repeated webhook deliveries.

## Error Handling

A separate n8n workflow monitors automatic production execution failures.

When the main workflow fails, the Error Trigger initiates an administrator notification containing execution details and error information.

## Project Structure

```text
ai-powered-customer-enquiry-management/
│
├── README.md
│
├── database/
│   └── schema.sql
│
├── workflows/
│   ├── 01-Customer-Enquiry-Intake.json
│   ├── 02-Customer-Enquiry-Error-Handler.json
│   └── README.md
│
└── docs/
    ├── test_cases.md
    ├── system-architecture.png
    │
    └── screenshots/
        ├── workflow-01-customer-enquiry-intake.png
        ├── workflow-02-error-handler.png
        ├── customer-acknowledgement-email.png
        ├── admin-priority-alert.png
        └── error-notification-email.png
```

## Testing

The project was tested using sample customer submissions covering:

- Normal enquiries.
- High-priority enquiries.
- Urgent technical support enquiries.
- Optional customer information.
- Duplicate webhook deliveries.
- AI classification and database updates.
- Customer acknowledgement emails.
- Conditional administrator notifications.
- Controlled production workflow failures.

## Setup and Configuration

To recreate the automation:

1. Create a Tally customer enquiry form.
2. Set up an n8n instance.
3. Configure the Supabase PostgreSQL database using the provided schema.
4. Connect Tally to the n8n webhook.
5. Configure Google Gemini API credentials.
6. Configure Gmail credentials.
7. Import the workflow JSON files.
8. Reconnect the required credentials.
9. Configure the production webhook and error workflow.

Credentials and API keys must be configured privately within the respective platforms.

## Security Considerations

- API keys and database passwords are not included in this repository.
- Customer information and real submission records must not be published.
- Workflow exports must be checked and sanitised before sharing.
- Database access is protected using Row Level Security.

## Learning Outcomes

Through this project, I gained practical experience in:

- Workflow automation using n8n.
- REST API and webhook integrations.
- JavaScript and JSON data manipulation.
- PostgreSQL database design.
- AI API integration and structured output processing.
- Conditional logic and workflow routing.
- Database constraints and duplicate prevention.
- Error monitoring and troubleshooting.

## Author

Developed as a hands-on portfolio project to demonstrate practical skills in AI automation, workflow integration and backend data management.
