with opensky_states as (
    select *
    from {{ ref('stg_opensky__states') }}
)

, handle_time_position_duplicates as (
    select
        icao24
        , callsign
        , origin_country
        , time_position
        , last_contact as last_contact_at_position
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
        , position_sources

        , list(snapshot_time order by snapshot_time) over(
            partition by icao24, time_position
        ) as snapshot_times

    from opensky_states

    where
        time_position is not null
        and longitude is not null
        and latitude is not null

    qualify (
        row_number() over(
            partition by
                icao24
                , time_position
            order by
                snapshot_time
        )
    ) = 1
)

select *
from handle_time_position_duplicates