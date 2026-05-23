{%set cols=['LISTING_ID','BOOKING_DATE','NIGHTS_BOOKED'] %}

select 
{%for col in cols%}
{{col}}
{% if not loop.last%} , {%endif%}
{% endfor %}

from {{ ref('bronze_bookings') }}

