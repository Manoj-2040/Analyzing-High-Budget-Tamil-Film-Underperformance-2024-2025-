SELECT 
  Budget_Category,
  Box_Office_Verdict,
  COUNT(*) as Film_Count,
  ROUND(AVG(Budget_Crores), 2) as Avg_Budget,
  ROUND(AVG(Worldwide_Collection_Crores), 2) as Avg_Collection,
  ROUND(AVG(ROI_Percentage), 2) as Avg_ROI,
  ROUND(MIN(ROI_Percentage), 2) as Min_ROI,
  ROUND(MAX(ROI_Percentage), 2) as Max_ROI
FROM 
  `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY 
  Budget_Category, Box_Office_Verdict
ORDER BY 
  Budget_Category, Box_Office_Verdict;