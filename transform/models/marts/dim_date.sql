{{
    config(materialized='table')
}}

{% set end_date = (modules.datetime.date.today().year + 5) ~ '-12-31' %}

{{ 
    dbt_date.get_date_dimension('2026-01-01', end_date) 
}}