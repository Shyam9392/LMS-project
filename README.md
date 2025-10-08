# LMS Project (Learning Management System) - SQL Database

This project implements a relational database for a Learning Management System (LMS) using MySQL. It includes schema definitions, sample data population, reporting queries, and performance optimizations.

## Project Structure

- [`schema.sql`](schema.sql): Defines all tables, relationships, constraints, and indexes for the LMS database.
- [`populate_data.sql`](populate_data.sql): Populates the database with realistic sample data for instructors, students, courses, modules, enrollments, grades, and attendance.
- [`reporting_queries.sql`](reporting_queries.sql): Contains standard queries and advanced analytical reports for extracting insights from the LMS data.
- [`optimized_queries.sql`](optimized_queries.sql): Adds additional indexes for query performance optimization.
- `ER_Diagram.pdf`: Entity-Relationship diagram visualizing the database structure.

## Setup Instructions

1. **Create the Database Schema**
   - Run [`schema.sql`](schema.sql) in your MySQL environment.

2. **Populate Sample Data**
   - Execute [`populate_data.sql`](populate_data.sql) to insert demo records.

3. **Optimize Performance**
   - Apply indexes by running [`optimized_queries.sql`](optimized_queries.sql).

4. **Run Reports**
   - Use [`reporting_queries.sql`](reporting_queries.sql) to generate standard and advanced reports.

## Features

- **Normalized schema** with referential integrity and constraints.
- **Sample data** for realistic testing and demonstration.
- **Reporting queries** for student progress, instructor performance, course completion rates, and more.
- **Indexes** for efficient query execution.

## Requirements

- MySQL 8.0+ (recommended for full support of constraints and features)
- SQL client (e.g., MySQL Workbench, DBeaver, or command-line)

## Usage

1. Import the schema and data scripts in order.
2. Run reporting queries to analyze LMS data.
3. Review the ER diagram for a visual overview of the database.

## License

This project is provided for educational and demonstration purposes.
