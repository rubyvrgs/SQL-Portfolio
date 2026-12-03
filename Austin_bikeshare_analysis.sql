
-- Austin Bike Share Analysis
-- Dataset: Google BigQuery Public Data
-- Objective: Identify the bike with the highest total
-- usage time and its most frequent departure station.


-- Identify the bike with the highest total trip duration.

WITH longest_used_bike AS (
    SELECT
        bike_id,
        SUM(duration_minutes) AS trip_duration
    FROM
        `bigquery-public-data.austin_bikeshare.bikeshare_trips`
    GROUP BY
        bike_id
    ORDER BY
        trip_duration DESC,
        bike_id
    LIMIT 1
)

-- Identify the station where this bike departs most often.

SELECT
    trips.start_station_id,
    COUNT(*) AS trip_count
FROM
    longest_used_bike AS longest
INNER JOIN
    `bigquery-public-data.austin_bikeshare.bikeshare_trips` AS trips
    ON longest.bike_id = trips.bike_id
GROUP BY
    trips.start_station_id
ORDER BY
    trip_count DESC,
    trips.start_station_id
LIMIT 1;


/*
Business Applications

This project analyzes bike usage and departure station
activity using publicly available bike share data.

Identifying bikes with high usage can help bike share
companies prioritize maintenance and monitor equipment
utilization.

Understanding departure station activity can support
further analysis of bike availability, fleet distribution,
and station demand.

These insights can contribute to operational planning
and resource allocation when combined with additional
fleet and station data.
*/
