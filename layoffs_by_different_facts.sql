USE `layoffs_db`;

SHOW TABLES;

##################### finding the total layoffs_event and total_laid_offs by year #######################

SELECT * FROM layoffs_db.base_cleaned;

SELECT year(date) as layoffs_year,
       sum(total_laid_off) as total_laid_off,
       count(*) as layoffs_events
FROM layoffs_db.base_cleaned
group by year(date)
order by layoffs_year;

#################### finding top 10 companies ###################

SELECT company,
       sum(total_laid_off) as total_cut,
       round(avg(percentage_laid_off) * 100,1) as avg_pct
FROM layoffs_db.base_cleaned
group by company
order by total_cut desc limit 10;

#####################  finding top 5 industries ###################

SELECT industry,
       sum(total_laid_off) as total_cut,
       count(distinct company) as count
FROM layoffs_db.base_cleaned
group by industry
order by total_cut desc limit 5;

#################### finding top 5 stages ##########################

SELECT stage,
       sum(total_laid_off) as total_cut,
       count(*) as events
FROM layoffs_db.base_cleaned
group by stage
order by total_cut desc limit 5;


################### finding location wise total laid off ##################

SELECT country,
	   sum(total_laid_off) as total_cut
FROM layoffs_db.base_cleaned
group by country
order by total_cut desc;

################# finding month wise total laid off ###################

SELECT monthname(date) as month_name,
       sum(total_laid_off) as total_cut
FROM layoffs_db.base_cleaned
group by monthname(date)
order by total_cut desc limit 5; 


################### average percentage laid off ########################

SELECT round(avg(percentage_laid_off) * 100,1) as avg_pct_laid_off,
       count(*) as companies_effected
FROM layoffs_db.base_cleaned
where percentage_laid_off is not null;
       
       
#################### total laid off ###########################

SELECT company,
       industry,
       total_laid_off
FROM layoffs_db.base_cleaned
where percentage_laid_off = 1
order by total_laid_off desc;




       