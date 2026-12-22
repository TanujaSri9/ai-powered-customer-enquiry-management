# n8n Workflow Documentation

This directory contains the exported n8n workflows developed for the AI-Powered Customer Enquiry Management & Lead Prioritisation System.

The automation uses n8n to connect customer enquiry collection, database management, AI classification and email communication.

## 1. Workflow Overview

The project contains two primary workflows.

### Workflow 01: Customer Enquiry Intake

**File:** `customer-enquiry-intake.json`

**Purpose:** Automate the complete customer enquiry management process.

Main components:

| Node / Component | Responsibility |
|---|---|
| Webhook | Receives customer submissions from Tally |
| JavaScript Code | Extracts, validates and transforms incoming JSON data |
| PostgreSQL Insert | Stores customer enquiry information in Supabase |
| Google Gemini | Analyses and classifies customer enquiries |
| PostgreSQL Update | Updates the existing customer record with AI results |
| Gmail | Sends customer acknowledgement emails |
| IF | Routes enquiries based on AI-assigned priority |
| Gmail – Admin Notification | Sends notifications for High and Urgent enquiries |

### Workflow 02: Customer Enquiry Error Handler

**File:** `error-handler.json`

**Purpose:** Monitor automatic workflow execution failures and notify the administrator.

Main components:

| Node / Component | Responsibility |
|---|---|
| Error Trigger | Receives workflow execution failure information |
| Gmail | Sends an administrator notification containing error details |

This workflow is configured as the error workflow for the main customer enquiry automation.

## 2. Main Workflow Architecture

```mermaid
flowchart TD
    A[Tally Form] --> B[n8n Webhook]
    B --> C[JavaScript Transformation]
    C --> D[Supabase Insert]
    D --> E[Gemini AI Classification]
    E --> F[Supabase Update]
    F --> G[Customer Acknowledgement]
    G --> H{Priority Check}
    H -->|Urgent| I[Urgent Admin Email]
    H -->|High| J[High Priority Admin Email]
    H -->|Normal| K[No Admin Alert - End]
```

## 3. Error Handling Architecture

```mermaid
flowchart TD
    A[Automatic Workflow Execution]
    A --> B{Execution Successful?}
    B -->|Yes| C[Continue Normal Processing]
    B -->|No| D[Error Trigger]
    D --> E[Administrator Email Notification]
```

## 4. Importing the Workflows

To recreate the automation:

1. Create an n8n account or open an existing n8n instance.
2. Download the required workflow JSON file from this repository.
3. Open the n8n dashboard.
4. Import the JSON workflow.
5. Reconfigure the required application credentials.
6. Verify the Supabase database connection.
7. Configure the Tally webhook URL.
8. Assign the Error Handler workflow to the main workflow.
9. Test the workflow before publishing it.

## 5. Required Credentials and Integrations

The workflows require connections to:

- Tally webhook integration
- Supabase PostgreSQL database
- Google Gemini API
- Gmail account

**Important:** Credentials are not included in the exported workflow files. Each user must configure their own credentials within n8n.

Production webhook URLs and sensitive configuration values should also be replaced with the user's own settings.

## 6. Security Considerations

- Never upload API keys or database passwords.
- Do not publish real customer information.
- Review exported workflow JSON files before uploading.
- Keep OAuth credentials and authentication tokens private.
- Configure database access permissions appropriately.

## 7. Workflow Files

The following workflow exports are included in this directory:

- `customer-enquiry-intake.json`
- `error-handler.json`

These files represent the automation workflows developed for this project.
