  With bike as
   (select 
   distinct
   START_STATIO_ID as STATION_ID,
   START_STATION_NAME AS STATION_NAME,
   START_LAT AS STATION_LAT,
   START_LNG AS STATION_LNFG
from {{ source('demo','bike') }}
Where started_at!='started_at'
)

   select
   *
   from bike