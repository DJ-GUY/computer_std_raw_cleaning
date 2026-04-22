--Dim_date --
  SELECT 
       [Purchase_date]
      ,[Ship_date]
     INTO dim_date_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

  SELECT * FROM [computer_std_raw].[dbo].[dim_date_data]

    --Dim_place--

  SELECT  DISTINCT
       [Continent]
      ,[Country_or_State]
      ,[Province_or_city]
    INTO dim_place_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
  
  SELECT * FROM [computer_std_raw].[dbo].[dim_place_data]

 --Dim_store staging --
  SELECT 
       [Shop_Name]
      ,[Shop_Age]
     INTO dim_store_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
  
    SELECT * FROM [computer_std_raw].[dbo].[dim_store_data]

--Dim_sales--
SELECT 
      [Sales_Person_Name]
      ,[Sales_Person_Department]
      ,[Sale_Price]
      INTO dim_sales_data
  FROM  [computer_std_raw].[dbo].[1772542271737_pc_data]

  SELECT * FROM  [computer_std_raw].[dbo].[dim_sales_data]
   
   --Dim_pc--
  SELECT 
       [PC_Make]
      ,[PC_Model]
      ,[Storage_type]
      ,[RAM]
      ,[Storage_Capacity]
      ,[Low]
      INTO dim_make_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

  SELECT * FROM [computer_std_raw].[dbo].[dim_make_data]

    --Dim_payment--
  SELECT 
      [Payment_Method]
      INTO dim_payment_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

  SELECT * FROM [computer_std_raw].[dbo].[dim_payment_data]

--Dim_channel--
  SELECT
      [Channel]
      INTO dim_channel_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
  
   SELECT * FROM [computer_std_raw].[dbo].[dim_channel_data]


   --fact_price--
  SELECT
      [Cost_Price]
      ,[Sale_Price]
      ,[Discount_Amount]
      ,[Finance_Amount]
      ,[Credit_Score]
      ,[Cost_of_Repairs]
      ,[Total_Sales_per_Employee]
      ,[PC_market_price]
      INTO fact_price_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
  
   SELECT * FROM [computer_std_raw].[dbo].[fact_price_data]

    ---Dim_customer
  SELECT
       [Customer_Name]
      ,[Customer_Surname]
      ,[Customer_Contact_Number]
      ,[Customer_Email_Address]
     INTO dim_customer_data
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

 SELECT * FROM [pc_sales_raw_std].[dbo].[dim_customer_data]