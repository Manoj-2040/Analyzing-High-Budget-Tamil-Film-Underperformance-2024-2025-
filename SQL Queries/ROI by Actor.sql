SELECT
  Lead_Actor,
  COUNT(*) as Films,
  AVG(ROI_Percentage) as Avg_ROI
FROM 
  `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY 
  Lead_Actor
ORDER BY 
  Avg_ROI DESC;