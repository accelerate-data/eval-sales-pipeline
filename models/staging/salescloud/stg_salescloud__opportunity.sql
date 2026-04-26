{{ config(materialized='view') }}

with source as (
    select * from {{ source('salescloud', 'opportunity') }}
),

renamed as (
    select
        -- Primary key
        id as opportunity_id,

        -- Foreign keys
        accountid as account_id,
        ownerid as owner_id,

        -- Opportunity attributes
        name as opportunity_name,
        stagename as stage_name,
        type as opportunity_type,
        leadsource as lead_source,

        -- Amounts and metrics
        amount,
        probability,
        expectedrevenue as expected_revenue,

        -- Dates (source stores as VARCHAR; cast to proper types)
        TRY_CAST(createddate AS TIMESTAMP) as created_date,
        TRY_CAST(closedate AS DATE) as close_date,
        TRY_CAST(laststagechangedate AS DATE) as last_stage_change_date,

        -- Flags (source stores as BIGINT 1/0; cast to BOOLEAN)
        CAST(isclosed AS BOOLEAN) as is_closed,
        CAST(iswon AS BOOLEAN) as is_won,

        -- Audit fields
        TRY_CAST(lastmodifieddate AS TIMESTAMP) as last_modified_date

    from source
)

select * from renamed
