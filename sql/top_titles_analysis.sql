-- 1. Best-selling game per platform
SELECT platform, title, units_million
FROM top_titles
WHERE rank = 1;

-- 2. Combined sales of the top five games per platform
SELECT platform, SUM(units_million) AS top5_million
FROM top_titles
GROUP BY platform;

-- 3. Share of the top five in all software sales per platform
SELECT top_titles.platform,
       ROUND(SUM(units_million) / software_million * 100, 1) AS share_percent
FROM top_titles
JOIN lifetime_sales ON top_titles.platform = lifetime_sales.platform
GROUP BY top_titles.platform;
