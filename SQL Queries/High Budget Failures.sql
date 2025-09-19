SELECT
  Movie_Name,
  Budget_Crores,
  Worldwide_Collection_Crores,
  ROI_Percentage,
  Success,
  Risk_Level
FROM 
  `jovial-lamp-469115-p9.tamil_cinema_analysis.movies_data`
WHERE 
  Budget_Crores >= 200 AND Success = 0;