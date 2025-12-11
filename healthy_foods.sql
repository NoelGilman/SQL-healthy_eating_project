use healthy;
select * from healthy_eating_dataset;

#Total Calories in Each Diet
select diet_type, count(*) as diet,
sum(calories) as sum_of_calories
from healthy_eating_dataset
group by diet_type;

# Top 10 High calorie meals
select meal_name,
	calories
    from healthy_eating_dataset
    order by calories desc
    limit 10;

# Top 10  low calorie meals
  select distinct meal_name,
	 calories
    from healthy_eating_dataset
    order by calories asc
    limit 10;     
    
   # which diet is healthy? 
     select diet_type, count(*) as diet,
     sum(is_healthy) as healthy
    from healthy_eating_dataset
    group by diet_type;
      
      # which type of meal is healthy?
select meal_type, count(*) as meal,
     sum(is_healthy) as healthy
    from healthy_eating_dataset
    group by meal_type; 
    
     # TOP 10 weight gain foods
    select meal_name as weight_gain_food,
     sum(calories) as calories,
     sum(fat_g) as fat,
     sum(sugar_g) as sugar,
     sum(cholesterol_mg) as cholesterol
     from healthy_eating_dataset
     where calories >= 1000
     group by meal_name
     order by meal_name desc
     limit 10;

   
   # Top 10 weight loss foods
      select meal_name as weight_loss_food,
     sum(protein_g) as protein,
     sum(fiber_g) as fat,
     sum(is_healthy) as healthy
     from healthy_eating_dataset
     group by meal_name
     order by meal_name desc
     limit 10;
     
     # How many cuisine are there in a meal?
     select cuisine, count(*) as total_meals
     from healthy_eating_dataset
     group by cuisine
     order by total_meals desc
     limit 10;
     
     #which type of meal is healthy?
     select meal_type,
     avg(is_healthy) as healthy
     from healthy_eating_dataset
     group by meal_type;
     
     # How does cooking time affect food?
     select meal_name, cook_time_min,
     case 
      when cook_time_min = '<=29' 
      then 'good_time'
      when cook_time_min between 30 and 50 then 'moderate'
      else 'long_time'
      end as time_category
      from healthy_eating_dataset;
      
      
      
        
     
     
      
     
     
       

