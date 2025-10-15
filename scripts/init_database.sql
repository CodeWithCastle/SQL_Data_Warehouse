/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    - This script creates a new database named 'SQLDataWarehouse' after checking if it already exists. 
    If the database exists, it is dropped and recreated.
*/

use Master;
GO

-- Drop the database if it already exists
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'SQLDataWarehouse')
BEGIN
    ALTER DATABASE SQLDataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SQLDataWarehouse
END;
GO

-- Create the 'SQLDataWarehouse' database
CREATE DATABASE SQLDataWarehouse
GO

USE SQLDataWarehouse
GO

