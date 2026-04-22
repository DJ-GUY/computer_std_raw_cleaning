
--CREATE DATABASE computer_std_raw
--CREATE DATABASE pc_sale_dhw

-- Create computer_std_raw this line of code allows you to run the create database many times you want
IF DB_ID('computer_std_raw') IS NULL
BEGIN
    CREATE DATABASE computer_std_raw;
END
GO

-- Create pc_sale_dhw if it doesn't exist
IF DB_ID('pc_sale_dhw') IS NULL
BEGIN
    CREATE DATABASE pc_sale_dhw;
END
GO

-- Use computer_std_raw
USE computer_std_raw;
GO