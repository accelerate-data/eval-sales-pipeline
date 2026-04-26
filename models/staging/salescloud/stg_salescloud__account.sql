{{ config(materialized='view') }}

with source as (
    select * from {{ source('salescloud', 'account') }}
),

renamed as (
    select
        -- Primary key
        id as account_id,

        -- Account attributes
        name as account_name,
        type as account_type,
        industry,

        -- Contact info
        billingcity as billing_city,
        billingstate as billing_state,
        billingcountry as billing_country,

        -- Foreign keys
        ownerid as owner_id,

        -- Audit fields
        TRY_CAST(createddate AS TIMESTAMP) as created_date,
        TRY_CAST(lastmodifieddate AS TIMESTAMP) as last_modified_date

    from source
)

select * from renamed
