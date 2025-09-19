SELECT 
  Budget_Risk_Category,
  COUNT(*) as Film_Count,
  ROUND(AVG(Budget_Crores), 2) as Avg_Budget,
  ROUND(AVG(Worldwide_Collection_Crores), 2) as Avg_Worldwide_Collection,
  ROUND(AVG(Tamil_Nadu_Collection_Crores), 2) as Avg_Tamil_Nadu_Collection,
  ROUND(AVG(Overseas_Collection_Crores), 2) as Avg_Overseas_Collection,
  ROUND(AVG(Tamil_Nadu_Share_Percentage), 2) as Avg_Tamil_Nadu_Share,
  ROUND(AVG(Overseas_Share_Percentage), 2) as Avg_Overseas_Share,
  ROUND(AVG(ROI_Percentage), 2) as Avg_ROI,
  -- Calculate correlation coefficients
  ROUND(CORR(Budget_Crores, Worldwide_Collection_Crores), 3) as Budget_Collection_Correlation
FROM `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY Budget_Risk_Category
ORDER BY Avg_Budget DESC;