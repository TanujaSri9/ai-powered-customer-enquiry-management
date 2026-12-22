# Test Cases – AI-Powered Customer Enquiry Management System

## 1. Overview

This document describes the testing scenarios performed on the AI-Powered Customer Enquiry Management & Lead Prioritisation System.

The objective of testing is to verify that customer enquiries are received, processed, classified, stored and communicated correctly through the automated workflow.

## 2. Testing Environment

| Component | Technology |
|---|---|
| Customer Form | Tally |
| Workflow Automation | n8n |
| Data Transformation | JavaScript |
| Database | Supabase PostgreSQL |
| AI Classification | Google Gemini API |
| Email Communication | Gmail |
| API Testing | Hoppscotch |

## 3. Functional Test Cases

### TC-01: Customer Enquiry Submission

**Objective:** Verify that customers can submit enquiries through the Tally form.

**Test Data:** Sample customer information containing name, email, service selection, expected timeline and enquiry description.

**Expected Result:**
- Form submission should be successful.
- Customer should receive the Thank You confirmation page.
- Tally should generate a unique submission identifier.

**Status:** PASS

### TC-02: Webhook Integration

**Objective:** Verify that Tally successfully sends customer submissions to n8n.

**Expected Result:**
- n8n Webhook should receive the submission.
- Incoming JSON payload should contain customer information.
- Submission identifier should be available for further processing.

**Status:** PASS

### TC-03: Data Extraction and Transformation

**Objective:** Verify that JavaScript extracts and transforms incoming Tally data correctly.

**Expected Result:**
- Customer information should be extracted.
- Email addresses should be mapped correctly.
- Optional fields should remain NULL when no values are supplied.
- Numbering prefixes should be removed from choice values.
- Original webhook payload should be preserved.

**Status:** PASS

### TC-04: Database Insertion

**Objective:** Verify that customer information is stored in Supabase PostgreSQL.

**Expected Result:**
- A new record should be created in the `customer_enquiries` table.
- Customer information and enquiry details should be stored correctly.
- Database-generated identifiers and timestamps should be populated.

**Status:** PASS

### TC-05: Duplicate Submission Protection

**Objective:** Prevent repeated delivery of the same Tally submission from creating duplicate database records.

**Implementation:**
- Unique constraint on `tally_submission_id`.
- PostgreSQL Skip on Conflict configuration in n8n.

**Expected Result:**
Repeated delivery of the same submission should not create another database record.

**Status:** Implemented. Same-ID replay test should be documented separately.

### TC-06: AI-Based Enquiry Classification

**Objective:** Verify that Google Gemini classifies customer enquiries.

**Classification Categories:**
- Pricing Enquiry
- Product/Service Information
- Technical Support
- General Enquiry

**Priority Levels:**
- Normal
- High
- Urgent

**Expected Result:**
Gemini should return the primary category, optional secondary category, priority, classification reason and follow-up requirement.

**Status:** PASS

### TC-07: Database Classification Update

**Objective:** Verify that AI-generated classification results update the existing customer record.

**Expected Result:**
- Primary category should be populated.
- Secondary category should be populated when applicable.
- Priority should be updated.
- Classification status should become `succeeded`.
- Classification reason should be stored.
- Follow-up requirement should be updated.

**Status:** PASS

### TC-08: Customer Acknowledgement Email

**Objective:** Verify automated acknowledgement emails through Gmail.

**Expected Result:**
Customers should receive an email confirming that their enquiries have been received.

**Status:** PASS

### TC-09: Priority-Based Administrator Notifications

**Objective:** Verify conditional administrator notifications.

| Priority | Expected Behaviour |
|---|---|
| Normal | No immediate administrator email |
| High | High-priority administrator notification |
| Urgent | Urgent administrator notification |

**Status:** PASS

### TC-10: Error Handling

**Objective:** Verify that the separate n8n Error Handler workflow detects production execution failures.

**Implementation:**
- Separate Error Trigger workflow.
- Gmail-based administrator error notifications.
- Error details included in notification emails.

**Expected Result:**
When an automatic production execution fails, the Error Handler should execute and notify the administrator.

**Status:** PASS

## 4. AI Classification Test Scenarios

| Scenario | Expected Category | Expected Priority |
|---|---|---|
| Customer exploring website development options | Product/Service Information | Normal |
| Customer needs an e-commerce website within three days | Product/Service Information | High |
| Existing website is down and customers cannot make payments | Technical Support | Urgent |
| Customer enquires about pricing packages | Pricing Enquiry | Normal |
| Customer needs mobile application development within one month | Product/Service Information | High |

## 5. Error Scenario Previously Encountered

During development, the Gemini API returned an incomplete response because the output token limit was insufficient.

**Observed issue:**
- Gemini returned an incomplete JSON response.
- JSON parsing failed.
- Classification values were missing.
- PostgreSQL rejected the update because `follow_up_required` received NULL.

**Resolution:**
- Increased the maximum output token limit to 2048.
- Added JSON fence removal and response cleaning before parsing.
- Verified successful classification and database updating.

This demonstrated the importance of validating AI-generated responses before database updates.

## 6. Testing Summary

The system was tested across the following major components:

- Customer enquiry collection.
- Webhook integration.
- JavaScript data transformation.
- PostgreSQL database insertion.
- AI classification and priority assessment.
- Database record updating.
- Customer email communication.
- Conditional administrator notifications.
- Production workflow error handling.

The main automation flow and its communication paths were successfully tested.

## 7. Conclusion

Testing demonstrated that the system can automate the customer enquiry management process, classify enquiries using AI, prioritise customer requirements, store structured information and trigger appropriate email notifications.

The project demonstrates practical experience with workflow automation, API integration, JavaScript, PostgreSQL, AI services and error handling.
