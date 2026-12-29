USE DataWarehouse
GO

CREATE OR ALTER PROCEDURE bronze.feed_data AS
BEGIN
    BEGIN TRY
    TRUNCATE TABLE bronze.crm_cust_info;

    BULK INSERT bronze.crm_cust_info
    FROM 'E:\DATA\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    )

    TRUNCATE TABLE bronze.crm_prd_info;

    BULK INSERT bronze.crm_prd_info
        FROM 'E:\DATA\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    )

    TRUNCATE TABLE bronze.crm_sales_details;

    BULK INSERT bronze.crm_sales_details
        FROM 'E:\DATA\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    )

    TRUNCATE TABLE bronze.erp_cust_az12;

    BULK INSERT bronze.erp_cust_az12
        FROM 'E:\DATA\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
        WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    )

    TRUNCATE TABLE bronze.erp_loc_a101;

    BULK INSERT bronze.erp_loc_a101
        FROM 'E:\DATA\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
        WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    )

    TRUNCATE TABLE bronze.erp_px_cat_g1v2;

    BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'E:\DATA\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    )
    END TRY
    BEGIN CATCH
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: ' + CAST (ERROR_STATE() AS NVARCHAR);
    END CATCH

END




