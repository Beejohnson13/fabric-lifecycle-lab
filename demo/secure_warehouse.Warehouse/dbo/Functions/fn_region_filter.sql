CREATE FUNCTION dbo.fn_region_filter(@region VARCHAR(50))
RETURNS TABLE
WITH SCHEMABINDING
AS
RETURN
    SELECT 1 AS result
    WHERE USER_NAME() = 'admin@co.com'
       OR EXISTS (
           SELECT 1
           FROM dbo.emp_region_map AS m
           WHERE m.user_email = USER_NAME()
             AND m.region = @region
       );

GO