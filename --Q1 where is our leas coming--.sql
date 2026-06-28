-- Overall question we came up with: Which combinations actually make the firm the most money?--


-- First question: Which marketing subsources generate the most converting cases?--
SELECT 
    marketing_subsource,
    COUNT(*) AS converted_leads
FROM dbo.final_proj
WHERE status = 'Converted' 
    AND marketing_subsource IS NOT NULL
GROUP BY marketing_subsource
ORDER BY converted_leads DESC;

-- Second Question: Which marketing subsources generate the highest average settlements?--
SELECT
    marketing_subsource,
    AVG(settlement) AS avg_settlement
FROM dbo.final_proj
WHERE status = 'Converted'
    AND marketing_subsource IS NOT NULL
GROUP BY marketing_subsource
ORDER BY avg_settlement DESC;

-- Third Question: Which marketing subsources generate the greatest total revenue? --
SELECT
    marketing_subsource,
    SUM(settlement) AS total_revenue
FROM dbo.final_proj
WHERE status = 'Converted'
    AND marketing_subsource IS NOT NULL
GROUP BY marketing_subsource
ORDER by total_revenue DESC;


-- Fourth Question: Which input_channels are associated with each marketing subsources?
SELECT
    marketing_subsource,
    input_channel,
    COUNT(*) AS lead_count
FROM dbo.final_proj
WHERE marketing_subsource IS NOT NULL
    AND input_channel IS NOT NULL
GROUP BY marketing_subsource, input_channel
ORDER BY marketing_subsource, lead_count DESC;


