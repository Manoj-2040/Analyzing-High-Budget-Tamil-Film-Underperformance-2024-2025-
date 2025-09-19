SELECT 
  Genre,
  COUNT(*) as Total_Movies,
  ROUND(AVG(Budget_Crores), 2) as Avg_Budget,
  ROUND(AVG(Worldwide_Collection_Crores), 2) as Avg_Collection,
  ROUND(AVG(ROI_Percentage), 2) as Avg_ROI,
  SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) as Success_Count,
  ROUND(
    (SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
    2
  ) as Success_Rate,
  -- Risk assessment
  CASE 
    WHEN AVG(Budget_Crores) >= 200 AND 
         (SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) < 50 
    THEN 'High Risk'
    WHEN AVG(Budget_Crores) >= 100 AND 
         (SUM(CASE WHEN Box_Office_Verdict IN ('Hit', 'Super Hit', 'Blockbuster') THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) < 40 
    THEN 'Medium Risk'
    ELSE 'Low Risk'
  END as Risk_Category
FROM `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY Genre
HAVING COUNT(*) >= 1
ORDER BY Success_Rate DESC, Avg_ROI DESC;