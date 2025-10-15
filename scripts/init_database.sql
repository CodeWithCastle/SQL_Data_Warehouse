/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    - This script creates a new database named 'SQLDataWarehouse' after checking if it already exists. 
    If the database exists, it is dropped and recreated.
    - Additionally, the script sets up three schemas 
    within the database: 'bronze', 'silver', and 'gold'.
	
WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists. 
    All data in the database will be permanently deleted. Proceed with caution 
    and ensure you have proper backups before running this script.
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

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO