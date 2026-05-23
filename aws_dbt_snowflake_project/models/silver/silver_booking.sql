{{  
    config(
        materialized='incremental',
        unique_key='BOOKING_ID'
    )
}}

select BOOKING_ID,LISTING_ID,BOOKING_DATE,
{{multipy('BOOKING_AMOUNT','NIGHTS_BOOKED',2)}} + CLEANING_FEE + SERVICE_FEE as TOTAL_AMOUNT ,
BOOKING_STATUS,
CREATED_AT
from {{ref('bronze_bookings')}}