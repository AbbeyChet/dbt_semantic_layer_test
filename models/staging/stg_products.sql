with source as (
    select * from {{ source('jaffle_shop', 'products') }}
)

,renamed as (
    select
        sku as product_id
        ,name as product_name
        ,type as product_type
        ,description as product_description
        ,DIV0(price, 100) as product_price
        ,COALESCE(type = 'jaffle', false) as is_food_item
        ,COALESCE(type = 'beverage', false) as is_drink_item
    from source
)

select * from renamed