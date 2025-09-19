SELECT
  Budget_Category,
  COUNT(*) as Movie_Count,
  SUM(Success) as Success_Count,
  ROUND(SUM(Success) * 100.0 / COUNT(*), 2) as Success_Rate
FROM 
  `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
GROUP BY 
  Budget_Category;