WITH
assistants_ranked AS (
    SELECT
        event_id,
        assistant_name,
        ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY assistant_name) AS rn
    FROM bank_assistants
),
consultations_ranked AS (
    SELECT
        event_id,
        consultation_date,
        ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY consultation_date) AS rn
    FROM consultations
),
issuances_ranked AS (
    SELECT
        event_id,
        issuance_date,
        ROW_NUMBER() OVER (PARTITION BY event_id ORDER BY issuance_date) AS rn
    FROM card_issuances
),
-- All (event_id, rn) positions that exist in ANY of the three sets
positions AS (
    SELECT event_id, rn FROM assistants_ranked
    UNION
    SELECT event_id, rn FROM consultations_ranked
    UNION
    SELECT event_id, rn FROM issuances_ranked
)
SELECT
    p.event_id,
    a.assistant_name,
    c.consultation_date,
    i.issuance_date
FROM positions p
LEFT JOIN assistants_ranked    a ON a.event_id = p.event_id AND a.rn = p.rn
LEFT JOIN consultations_ranked c ON c.event_id = p.event_id AND c.rn = p.rn
LEFT JOIN issuances_ranked     i ON i.event_id = p.event_id AND i.rn = p.rn
ORDER BY p.event_id, p.rn;