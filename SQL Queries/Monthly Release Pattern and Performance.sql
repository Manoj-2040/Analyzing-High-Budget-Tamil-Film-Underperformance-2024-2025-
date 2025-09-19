SELECT 
  EXTRACT(MONTH FROM Release_Date) as Release_Month,
  FORMAT_DATE('%B', DATE(Release_Date)) as Month_Name,
  COUNT(*) as Movies_Released,
  ROUND(AVG(Budget_Crores), 2) as Avg_Budget,
  ROUND(AVG(Worldwide_Collection_Crores), 2) as Avg_Collection,
  ROUND(AVG(ROI_Percentage), 2) as Avg_ROI,
  SUM(CASE WHEN Box_Office_Verdict IN ('Hit','Super Hit','Blockbuster') THEN 1 ELSE 0 END) as Success_Count,
  ROUND(
    (SUM(CASE WHEN Box_Office_Verdict IN ('Hit','Super Hit','Blockbuster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
    2
  ) as Success_Rate
FROM `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY Release_Month, Month_Name
ORDER BY Release_Month;