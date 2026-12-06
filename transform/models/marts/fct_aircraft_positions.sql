{{
    config(materialized='table')
}}

with opensky_states_positions as (
    select *
    from {{ ref('int_opensky__states_positions') }}
)

, decoded as (
    select
        p.*
        , s.description as position_source_desc

    from opensky_states_positions p

    left join {{ ref('opensky_position_sources') }} s
        on p.position_sources = s.position_source_code
)

, final as (
    select
        -- primary and foreign key identifiers
        sha256(
            icao24 || '|' || cast(time_position as varchar)
        ) as position_key
        , sha256(icao24) as aircraft_key
        , icao24
        , callsign

        , time_position
        , last_contact_at_position

        , origin_country
        , longitude
        , latitude
        , baro_altitude
        , on_ground
        , velocity
        , true_track
        , vertical_rate
        , geo_altitude
        , squawk
        , spi

        , position_source_desc
        , snapshot_times

    from decoded
)

select *
from final