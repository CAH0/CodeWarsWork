CREATE OR REPLACE FUNCTION weekdays(a DATE, b DATE)
RETURNS INTEGER
LANGUAGE SQL
IMMUTABLE
AS $$
    SELECT (
        -- Full weeks contribute 5 weekdays each
        (ABS(b - a) + 1) / 7 * 5
        +
        -- Remaining days need to be checked individually
        (
            SELECT COUNT(*)
            FROM generate_series(
                LEAST(a, b) + ((ABS(b - a) + 1) / 7) * 7,
                GREATEST(a, b),
                '1 day'::interval
            ) AS d
            WHERE EXTRACT(ISODOW FROM d) < 6
        )
    )::INTEGER;
$$;