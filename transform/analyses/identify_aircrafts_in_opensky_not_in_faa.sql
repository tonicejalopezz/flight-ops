with aircraft_positions as (
    select *
    from {{ ref('fct_aircraft_positions') }}
)

, dim_aircraft as (
    select *
    from {{ ref('dim_aircraft') }}
)

select
    ap.origin_country
    , count(distinct ap.icao24) as aircraft_counts

from aircraft_positions ap

where
    not exists (
        select 1
        from dim_aircraft da
        where ap.aircraft_key = da.aircraft_key
    )

group by
    1

order by 
    count(distinct ap.icao24) desc