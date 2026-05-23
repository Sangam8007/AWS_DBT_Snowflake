{{  config(
        materialized='incremental',
        unique_key='LISTING_ID'
    )   
}}

select LISTING_ID,
HOST_ID,
PROPERTY_TYPE,
ROOM_TYPE,
CITY,
COUNTRY,
ACCOMMODATES,
BATHROOMS,
PRICE_PER_NIGHT,
BEDROOMS,
CREATED_AT,
{{tag('PRICE_PER_NIGHT')}} as PRICE_BAND,
{{trimmer('PROPERTY_TYPE',node)}} AS PROPERTY_TYPE_TRIMMED

from {{ref('bronze_listings')}}