with cte as (
    select 
    to_timestamp(started_at) AS STARTED_AR,
    DATE(to_timestamp(started_at)) as DATE_STARTED_AT,
    HOUR(to_timestamp(started_at)) as HOUR_STARTED_AT,
    DAYNAME(to_timestamp(started_at)),
    CASE 
			WHEN DAYNAME(TO_TIMESTAMP(STARTED_AT)) in ('Sat','Sun')
			THEN 'WEEKEND'
			ELSE 'BUSINESSDAY'
			END AS DAY_TYPE,
			CASE WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) in (12,1,2)
				THEN 'WINTER'
				WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) in (3,4,5)
				THEN 'SPRING'
				WHEN MONTH(TO_TIMESTAMP(STARTED_AT)) in (6,7,8)
				THEN 'SUMMER'
				ELSE 'AUTUMN' 
				END AS STATION_OF_YEAR

     from {{ source('demo','bike') }}
    where started_at!='started_at'
)

select * from cte