-- =====================================================
-- AI-POWERED CUSTOMER ENQUIRY MANAGEMENT SYSTEM
-- Database: PostgreSQL
-- Platform: Supabase
-- Main Table: customer_enquiries
-- =====================================================


-- 1. CREATE CUSTOMER ENQUIRIES TABLE

CREATE TABLE public.customer_enquiries (

    -- Unique database record identifier
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    -- Tally submission identifier
    tally_submission_id TEXT NOT NULL UNIQUE,

    -- Customer information
    full_name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone_number TEXT,
    company_name TEXT,

    -- Enquiry information
    service_type TEXT NOT NULL,
    expected_timeline TEXT NOT NULL,
    enquiry_description TEXT NOT NULL,
    business_impact TEXT,

    -- AI classification
    primary_category TEXT,
    secondary_category TEXT,
    priority TEXT,

    classification_status TEXT
        NOT NULL DEFAULT 'pending',

    classification_reason TEXT,

    -- Email communication
    email_status TEXT
        NOT NULL DEFAULT 'not_attempted',

    email_attempt_count INTEGER
        NOT NULL DEFAULT 0
        CHECK (email_attempt_count >= 0),

    -- Follow-up and admin notifications
    follow_up_required BOOLEAN
        NOT NULL DEFAULT FALSE,

    admin_notified BOOLEAN
        NOT NULL DEFAULT FALSE,

    -- Original Tally webhook payload
    raw_payload JSONB,

    -- Timestamps
    created_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ
        NOT NULL DEFAULT NOW(),

    -- Validate primary category
    CONSTRAINT valid_primary_category CHECK (
        primary_category IS NULL OR primary_category IN (
            'pricing_enquiry',
            'product_service_information',
            'technical_support',
            'general_enquiry'
        )
    ),

    -- Validate secondary category
    CONSTRAINT valid_secondary_category CHECK (
        secondary_category IS NULL OR secondary_category IN (
            'pricing_enquiry',
            'product_service_information',
            'technical_support',
            'general_enquiry'
        )
    ),

    -- Validate priority
    CONSTRAINT valid_priority CHECK (
        priority IS NULL OR priority IN (
            'normal',
            'high',
            'urgent'
        )
    ),

    -- Validate classification status
    CONSTRAINT valid_classification_status CHECK (
        classification_status IN (
            'pending',
            'succeeded',
            'failed',
            'needs_review'
        )
    ),

    -- Validate email status
    CONSTRAINT valid_email_status CHECK (
        email_status IN (
            'not_attempted',
            'pending',
            'sent',
            'failed',
            'retrying'
        )
    )
);


-- 2. ENABLE ROW LEVEL SECURITY

ALTER TABLE public.customer_enquiries
ENABLE ROW LEVEL SECURITY;


-- 3. REVOKE PUBLIC API ACCESS

REVOKE ALL ON TABLE public.customer_enquiries
FROM anon, authenticated;


-- 4. CREATE INDEXES

CREATE INDEX idx_customer_enquiries_email
ON public.customer_enquiries(email);

CREATE INDEX idx_customer_enquiries_created_at
ON public.customer_enquiries(created_at DESC);


-- 5. CREATE AUTOMATIC UPDATED_AT FUNCTION

CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


-- 6. CREATE UPDATED_AT TRIGGER

DROP TRIGGER IF EXISTS customer_enquiries_updated_at
ON public.customer_enquiries;

CREATE TRIGGER customer_enquiries_updated_at
BEFORE UPDATE ON public.customer_enquiries
FOR EACH ROW
EXECUTE FUNCTION public.set_updated_at();


-- =====================================================
-- DATABASE SETUP COMPLETED
-- =====================================================
