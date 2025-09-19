SELECT 
  Movie_Name,
  Budget_Crores,
  Worldwide_Collection_Crores,
  (Budget_Crores - Worldwide_Collection_Crores) as Loss_Amount,
  ROUND(((Worldwide_Collection_Crores - Budget_Crores) / Budget_Crores * 100), 2) as ROI_Percentage,
  ROUND((Worldwide_Collection_Crores / Budget_Crores * 100), 2) as Recovery_Percentage,
  Genre,
  Lead_Actor,
  Director,
  Release_Date,
  Box_Office_Verdict
FROM 
  `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
WHERE 
  Budget_Crores >= 200 
  AND Box_Office_Verdict IN ('Flop', 'Disaster')
ORDER BY 
  Loss_Amount DESC;