# Universe Database Project

## Purpose of the Project
Developed a relational database using PostgreSQL to model a universe system containing galaxies, stars, planets, moons, and asteroids.

The project demonstrates:
- Relational database design
- Primary and foreign key relationships
- SQL table creation
- Data insertion
- Basic SQL data analysis queries

---

## Tools and Technologies Used
- PostgreSQL
- SQL
- Git
- GitHub

---

## Database Tables
The database contains the following tables:
- galaxy
- star
- planet
- moon
- asteroid

---

## Sample Data Analysis Queries

### Find the number of planets that have an atmosphere
```sql
SELECT COUNT(*) AS planets_with_atmosphere
FROM planet
WHERE has_atmosphere = true;
```

### Find the number of stars in each galaxy
```sql
SELECT name AS "Galaxy Name",
       number_of_stars AS "Number of Stars"
FROM galaxy;
```

### Find the planet with the maximum number of moons
```sql
SELECT name AS planet,
       number_of_moons AS moon_count
FROM planet
ORDER BY number_of_moons DESC
LIMIT 1;
```

### Find the planet with the minimum number of moons
```sql
SELECT name AS planet,
       number_of_moons AS moon_count
FROM planet
ORDER BY number_of_moons
LIMIT 1;
```

---

## What I Learned
- Creating relational databases using PostgreSQL
- Using primary keys and foreign keys
- Writing SQL queries for analysis
- Using  GitHub for project management
- Structuring and organizing relational data
