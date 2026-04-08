create database Student_Performance ;
use Student_Performance;

create table Student_Performance
(
Student_id int primary key,
Name varchar(50),
Course varchar(30),
Score int,
Attendance int,
Mentor varchar(50),
Join_date date,
City varchar(50)
);

select * from student_performance;

insert into student_performance
values
(101,"Aarav Mehta","Data Science",88,92,"Dr.Sharma","2023-06-12","Mumbai"),
(102,"Riya Singh","Data Science",76,85,"Dr.Sharma","2023-07-01","Delhi"),
(103,"Kabir Khanna","Python",91,96,"Ms.Nair","2023-06-20","Mumbai"),
(104,"Tanvi Patel","SQL",84,89,"Mr. Iyer","2023-05-30","Bengaluru"),
(105,"Ayseha Khan","Python",67,81,"Ms.Nair","2023-07-10","Hyderabad"),
(106,"Dev Sharma","SQL",73,78,"Mr. Iyer","2023-05-28","Pune"),
(107,"Arjun Verma","Tableau",95,98,"Ms. Kapoor","2023-06-15","Delhi"),
(108,"Meera Pillai","Tableau",82,87,"Ms. Kapoor","2023-06-18","Kochi"),
(109,"Nikhil Rao","Data Science",79,82,"Dr. Sharma","2023-07-05","Chennai"),
(110,"Priya Desai","SQL",92,97,"Mr. Iyer","2023-05-27","Bengaluru"),
(111,"Siddharth Jain","Python",85,90,"Ms. Nair","2023-07-02","Mumbai"),
(112,"Sneha Kulkarni","Tableau",74,83,"Ms. Kapoor","2023-06-10","Pune"),
(113,"Rohan Gupta","SQL",89,91,"Mr. Iyer","2023-05-25","Delhi"),
(114,"Ishita Joshi","Data Science",93,97,"Dr. Sharma","2023-06-25","Bengaluru"),
(115,"Yuvraj Rao","Python",71,84,"Ms. Nair","2023-07-12","Hyderabad");



-- Q1. Create a ranking of students based on score (highest first).

select Student_ID,Name,Score,
rank() over(order by Score desc) AS Rank_Position
from student_performance;

-- Q2. Show each student's score and the previous student’s score (based on score order).

select Student_ID,Name,Score,
lag(Score) over (Order by score desc) as Previous_Score
from student_performance;
  
 -- Q3. Convert all student names to uppercase and extract the month name from join_date.
 
 select  upper(Name) as Name_in_Uppercase,monthname(join_date) as Month_name
 from student_performance;

-- Q4. Show each student's name and the next student’s attendance (ordered by attendance).

select Name, attendance
from student_performance
order by attendance desc ;

-- Q5 Assign students into 4 performance groups using NTILE().

select Student_ID,Name,Score,
NTILE(4) OVER (ORDER BY Score) AS Performance_Group
from student_performance; 

-- Q6. For each course, assign a row number based on attendance (highest first).

select Course,Student_ID,Name,Attendance,
row_number() over (partition by course order by attendance desc) as Row_Number_Attendance
from student_performance;

-- Q7. Calculate the number of days each student has been enrolled (from join_date to today).
-- (Assume current date = '2025-01-01')

select 	Student_ID,Name,Join_date,
Datediff("2025-01-01",Join_Date) as Days_Enrolled
from student_performance;

-- Q8. Format join_date as “Month Year” (e.g., “June 2023”).

select Name,Join_date,
date_format(Join_date,"%M %Y") as Month_Year
from student_performance;

-- Q9. Replace the city ‘Mumbai’ with ‘MUM’ for display purposes.

select Name,
case 
when City= "Mumbai" then "MUM"
else city
end as Display_City
from student_performance;

-- Q10.  For each course, find the highest score using FIRST_VALUE().

select Course,Name,Score,
first_value(score) over (partition by Course order by score desc) as Highest_Score
from student_performance;






 


 
 













