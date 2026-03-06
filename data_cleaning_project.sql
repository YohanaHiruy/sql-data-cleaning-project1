SELECT * FROM 
layoffs;

SELECT *,
ROW_NUMBER()  OVER(
partition by company,location,
industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) as row_num
 FROM layoffs_staging;
 
 with duplicate_cte as
 (
 SELECT *,
 ROW_NUMBER()  OVER(
partition by company,industry,total_laid_off,percentage_laid_off,'date') as row_num
 FROM layoffs_staging)
 
 SELECT * 
 from  duplicate_cte
 where row_num>1;
 
 SELECT * FROM 
layoffs_staging
where company='casper';
 
  with duplicate_cte as
 (
 SELECT *,
 ROW_NUMBER()  OVER(
partition by company,industry,total_laid_off,percentage_laid_off,'date') as row_num
 FROM layoffs_staging)
 
 DELETE
 from  duplicate_cte
 where row_num>1;
 
 
 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


 SELECT * FROM 
layoffs_staging2
where row_num>1;


 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

 SELECT * FROM 
layoffs_staging2
where row_num>1;

INSERT INTO layoffs_staging2
 SELECT *,
 ROW_NUMBER()  OVER(
partition by company,industry,total_laid_off,percentage_laid_off,'date') as row_num
 FROM layoffs_staging; 
 
  DELETE FROM 
layoffs_staging2
where row_num>1;

 SELECT * FROM 
layoffs_staging2;


SELECT company,trim(company)
from layoffs_staging2;

UPDATE layoffs_staging2
SET company = trim(company);

SELECT distinct country,trim(trailing '.'from country)
from layoffs_staging2
order by 1;

update layoffs_staging2
set country=trim(trailing '.'from country)
where country like 'united states%';

UPDATE layoffs_staging
set industry='crypto'
where industry like 'crypto';

SELECT `date` from
layoffs_staging2;

update layoffs_staging2
set date= str_to_date(`date`,'%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date`date ;

SELECT * FROM
layoffs_staging2
where total_laid_off is null 
and percentage_laid_off is null;

delete fROM
layoffs_staging2
where total_laid_off is null 
and percentage_laid_off is null;

SELECT * from
layoffs_staging2;

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

 
SELECT * FROM
layoffs_staging2
WHERE industry is null
OR industry='';

SELECT * FROM
layoffs_staging2
WHERE company='Airbnb';


SELECT t1.industry,t2.industry from
layoffs_staging2 t1
JOIN layoffs_staging2 t2
on t1.company=t2.company
and t1.location=t2.location
where t1.industry is null or t1.industry =''
and t2.industry is not null;

update layoffs_staging2
set industry=null
where industry='';


update layoffs_staging2 t1
JOIN layoffs_staging2 t2
on t1.company=t2.company
set t1.industry=t2.industry
where (t1.industry is null )
and t2.industry is not null;
 
 
 
 
 
 
 
 
 

 


 
 
 
 
 
 
 
 
 
 
 
 
 


