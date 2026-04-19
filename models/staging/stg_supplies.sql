with source as (
    select * from {{ source('jaffle_shop', 'supplies') }}
)

,renamed as (
    select
        concat( coalesce(nullif(id,''), '-1'), coalesce(nullif(sku,''), '-1'))::varchar as supply_uuid
        ,id as supply_id 
        ,sku as product_id
        ,name as supply_name
        ,DIV0(cost, 100) as supply_cost
        ,perishable as is_perishable_supply
    from source
)

select * from renamed