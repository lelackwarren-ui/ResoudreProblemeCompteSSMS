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
WHERE name = 'Nom du bases de donnée';

SELECT
    SUSER_SNAME(SUSER_SID('Nom du PC')) AS compte;

USE master;
GO

ALTER AUTHORIZATION ON DATABASE::NomDuDatabases TO sa;
GO

SELECT
    name,
    SUSER_SNAME(owner_sid) AS proprietaire
FROM sys.databases
WHERE name = 'Database';
