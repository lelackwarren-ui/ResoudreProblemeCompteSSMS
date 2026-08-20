SELECT 
    SUSER_SNAME() AS LoginSQL,
    ORIGINAL_LOGIN() AS LoginOriginal;

    SELECT
    name,
    type_desc,
    is_disabled
FROM sys.server_principals
WHERE name = SUSER_SNAME();

SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'UDM';

SELECT
    SUSER_SNAME(SUSER_SID('PC-WARREN-LWK\WINDOWS 11')) AS compte;

USE master;
GO

ALTER AUTHORIZATION ON DATABASE::UDM TO sa;
GO

SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'UDM';
