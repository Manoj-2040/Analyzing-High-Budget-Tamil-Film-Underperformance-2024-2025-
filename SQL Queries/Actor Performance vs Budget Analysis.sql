SELECT 
  Lead_Actor,
  COUNT(*) as Total_Films,
  ROUND(AVG(Budget_Crores), 2) as Avg_Budget,
  ROUND(AVG(Worldwide_Collection_Crores), 2) as Avg_Collection,
  ROUND(AVG(ROI_Percentage), 2) as Avg_ROI,
  SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) as Hits,
  SUM(CASE WHEN Box_Office_Verdict IN ('Flop', 'Disaster') THEN 1 ELSE 0 END) as Flops,
  ROUND(
    (SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
    2
  ) as Success_Rate,
  -- High budget performance
  SUM(CASE WHEN Budget_Crores >= 200 THEN 1 ELSE 0 END) as High_Budget_Films,
  SUM(CASE WHEN Budget_Crores >= 200 AND Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) as High_Budget_Hits
FROM `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY Lead_Actor
HAVING COUNT(*) >= 1
ORDER BY Avg_Budget DESC, Success_Rate DESC;