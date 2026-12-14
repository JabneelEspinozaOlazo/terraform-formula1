-- Capa Bronze: datos originales, sin conversion de tipos.
-- Ejecutar en dw_formula_1.
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'bronze')
    EXEC(N'CREATE SCHEMA bronze');
GO

IF OBJECT_ID(N'bronze.circuits', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[circuits] (
        [circuitId] NVARCHAR(1000) NULL,
        [circuitRef] NVARCHAR(1000) NULL,
        [name] NVARCHAR(1000) NULL,
        [location] NVARCHAR(1000) NULL,
        [country] NVARCHAR(1000) NULL,
        [lat] NVARCHAR(1000) NULL,
        [lng] NVARCHAR(1000) NULL,
        [alt] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.constructors', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[constructors] (
        [constructorId] NVARCHAR(1000) NULL,
        [constructorRef] NVARCHAR(1000) NULL,
        [name] NVARCHAR(1000) NULL,
        [nationality] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.drivers', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[drivers] (
        [driverId] NVARCHAR(1000) NULL,
        [driverRef] NVARCHAR(1000) NULL,
        [number] NVARCHAR(1000) NULL,
        [code] NVARCHAR(1000) NULL,
        [forename] NVARCHAR(1000) NULL,
        [surname] NVARCHAR(1000) NULL,
        [dob] NVARCHAR(1000) NULL,
        [nationality] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.races', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[races] (
        [raceId] NVARCHAR(1000) NULL,
        [year] NVARCHAR(1000) NULL,
        [round] NVARCHAR(1000) NULL,
        [circuitId] NVARCHAR(1000) NULL,
        [name] NVARCHAR(1000) NULL,
        [date] NVARCHAR(1000) NULL,
        [time] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL,
        [fp1_date] NVARCHAR(1000) NULL,
        [fp1_time] NVARCHAR(1000) NULL,
        [fp2_date] NVARCHAR(1000) NULL,
        [fp2_time] NVARCHAR(1000) NULL,
        [fp3_date] NVARCHAR(1000) NULL,
        [fp3_time] NVARCHAR(1000) NULL,
        [quali_date] NVARCHAR(1000) NULL,
        [quali_time] NVARCHAR(1000) NULL,
        [sprint_date] NVARCHAR(1000) NULL,
        [sprint_time] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.results', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[results] (
        [resultId] NVARCHAR(1000) NULL,
        [raceId] NVARCHAR(1000) NULL,
        [driverId] NVARCHAR(1000) NULL,
        [constructorId] NVARCHAR(1000) NULL,
        [number] NVARCHAR(1000) NULL,
        [grid] NVARCHAR(1000) NULL,
        [position] NVARCHAR(1000) NULL,
        [positionText] NVARCHAR(1000) NULL,
        [positionOrder] NVARCHAR(1000) NULL,
        [points] NVARCHAR(1000) NULL,
        [laps] NVARCHAR(1000) NULL,
        [time] NVARCHAR(1000) NULL,
        [milliseconds] NVARCHAR(1000) NULL,
        [fastestLap] NVARCHAR(1000) NULL,
        [rank] NVARCHAR(1000) NULL,
        [fastestLapTime] NVARCHAR(1000) NULL,
        [fastestLapSpeed] NVARCHAR(1000) NULL,
        [statusId] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.pit_stops', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[pit_stops] (
        [raceId] NVARCHAR(1000) NULL,
        [driverId] NVARCHAR(1000) NULL,
        [stop] NVARCHAR(1000) NULL,
        [lap] NVARCHAR(1000) NULL,
        [time] NVARCHAR(1000) NULL,
        [duration] NVARCHAR(1000) NULL,
        [milliseconds] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.qualifying', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[qualifying] (
        [qualifyId] NVARCHAR(1000) NULL,
        [raceId] NVARCHAR(1000) NULL,
        [driverId] NVARCHAR(1000) NULL,
        [constructorId] NVARCHAR(1000) NULL,
        [number] NVARCHAR(1000) NULL,
        [position] NVARCHAR(1000) NULL,
        [q1] NVARCHAR(1000) NULL,
        [q2] NVARCHAR(1000) NULL,
        [q3] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.sprint_results', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[sprint_results] (
        [resultId] NVARCHAR(1000) NULL,
        [raceId] NVARCHAR(1000) NULL,
        [driverId] NVARCHAR(1000) NULL,
        [constructorId] NVARCHAR(1000) NULL,
        [number] NVARCHAR(1000) NULL,
        [grid] NVARCHAR(1000) NULL,
        [position] NVARCHAR(1000) NULL,
        [positionText] NVARCHAR(1000) NULL,
        [positionOrder] NVARCHAR(1000) NULL,
        [points] NVARCHAR(1000) NULL,
        [laps] NVARCHAR(1000) NULL,
        [time] NVARCHAR(1000) NULL,
        [milliseconds] NVARCHAR(1000) NULL,
        [fastestLap] NVARCHAR(1000) NULL,
        [fastestLapTime] NVARCHAR(1000) NULL,
        [statusId] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.lap_times', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[lap_times] (
        [raceId] NVARCHAR(1000) NULL,
        [driverId] NVARCHAR(1000) NULL,
        [lap] NVARCHAR(1000) NULL,
        [position] NVARCHAR(1000) NULL,
        [time] NVARCHAR(1000) NULL,
        [milliseconds] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'bronze.status', N'U') IS NULL
BEGIN
    CREATE TABLE bronze.[status] (
        [statusId] NVARCHAR(1000) NULL,
        [status] NVARCHAR(1000) NULL
    );
END;
GO

-- Verificacion de las tablas creadas.
SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'bronze'
ORDER BY TABLE_NAME;
GO
