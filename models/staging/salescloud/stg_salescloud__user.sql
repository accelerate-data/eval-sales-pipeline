{{ config(materialized='view') }}

with source as (
    select * from {{ source('salescloud', 'user') }}
),

renamed as (
    select
        -- Primary key
        id as user_id,

        -- User attributes
        name as user_name,
        email,
        username,

        -- Role and profile
        userroleid as user_role_id,
        profileid as profile_id,
        title as job_title,

        -- Flags (source stores as BIGINT 1/0; cast to BOOLEAN)
        CAST(isactive AS BOOLEAN) as is_active,

        -- Audit fields
        TRY_CAST(createddate AS TIMESTAMP) as created_date,
        TRY_CAST(lastmodifieddate AS TIMESTAMP) as last_modified_date

    from source
)

select * from renamed
