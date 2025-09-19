SELECT 
  Budget_Category,
  COUNT(*) as Total_Films,
  ROUND(AVG(Budget_Crores), 2) as Avg_Budget,
  ROUND(SUM(Budget_Crores), 2) as Total_Investment,
  ROUND(AVG(Worldwide_Collection_Crores), 2) as Avg_Collection,
  ROUND(SUM(Worldwide_Collection_Crores), 2) as Total_Collection,
  ROUND(AVG(ROI_Percentage), 2) as Avg_ROI,
  SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) as Success_Count,
  ROUND(
    (SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
    2
  ) as Success_Rate,
  SUM(CASE WHEN Box_Office_Verdict IN ('Flop', 'Disaster') THEN 1 ELSE 0 END) as Failure_Count,
  ROUND(
    (SUM(CASE WHEN Box_Office_Verdict IN ('Flop', 'Disaster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
    2
  ) as Failure_Rate
FROM 
  `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY 
  Budget_Category
ORDER BY 
  Avg_Budget DESC;