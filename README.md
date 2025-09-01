# Pothole Repair System Database

A comprehensive database management system for tracking and managing pothole repair operations using MySQL, MongoDB, and Python-based data visualization.

## Project Overview

This system efficiently manages pothole repair requests, schedules repair work, tracks progress, and generates analytical reports. The project demonstrates full-stack data management capabilities across multiple database technologies.

## Features

- **Multi-Database Implementation**: MySQL for structured data, MongoDB for unstructured data
- **Comprehensive Data Model**: EER diagrams and UML class diagrams
- **Advanced SQL Queries**: Simple, aggregate, nested, correlated, and complex joins
- **NoSQL Operations**: Document-based queries and aggregation pipelines
- **Data Visualization**: Python-based charts and analytics
- **Real-World Application**: Addresses actual infrastructure maintenance challenges

## System Architecture

### Database Schema
- **MySQL**: Relational model with 10+ interconnected tables
- **MongoDB**: Document-based storage for flexible data structures
- **Python Integration**: Direct database connectivity for analytics

### Key Entities
- Users and complaint management
- Road Transportation Departments
- Engineers (Inspection and Quality Control)
- Contractors and payment tracking
- Road closure scheduling
- Treasury and fund procurement

## Technical Implementation

### MySQL Database Structure
```sql
-- Core tables
USER(username, name, address)
POTHOLE_COMPLAINT(pothole_id, location, size, road_type, username, department_id)
ROAD_TRANSPORTATION_DEPARTMENT(department_id, state, county, office_address)
ENGINEER(engineer_id, ssn, company_name)
-- Additional relationship tables for complex operations