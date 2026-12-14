-- Capa Silver: solo definicion de estructuras.
-- Las conversiones y limpieza se realizan en Azure Data Factory.
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'silver')
    EXEC(N'CREATE SCHEMA silver');
GO

IF OBJECT_ID(N'silver.circuits', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[circuits] (
        [circuitId] INT NULL,
        [circuitRef] NVARCHAR(1000) NULL,
        [name] NVARCHAR(1000) NULL,
        [location] NVARCHAR(1000) NULL,
        [country] NVARCHAR(1000) NULL,
        [lat] DECIMAL(9,6) NULL,
        [lng] DECIMAL(9,6) NULL,
        [alt] INT NULL,
        [url] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'silver.constructors', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[constructors] (
        [constructorId] INT NULL,
        [constructorRef] NVARCHAR(1000) NULL,
        [name] NVARCHAR(1000) NULL,
        [nationality] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'silver.drivers', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[drivers] (
        [driverId] INT NULL,
        [driverRef] NVARCHAR(1000) NULL,
        [number] INT NULL,
        [code] NVARCHAR(1000) NULL,
        [forename] NVARCHAR(1000) NULL,
        [surname] NVARCHAR(1000) NULL,
        [dob] DATE NULL,
        [nationality] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'silver.races', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[races] (
        [raceId] INT NULL,
        [year] INT NULL,
        [round] INT NULL,
        [circuitId] INT NULL,
        [name] NVARCHAR(1000) NULL,
        [date] DATE NULL,
        [time] NVARCHAR(1000) NULL,
        [url] NVARCHAR(1000) NULL,
        [fp1_date] DATE NULL,
        [fp1_time] NVARCHAR(1000) NULL,
        [fp2_date] DATE NULL,
        [fp2_time] NVARCHAR(1000) NULL,
        [fp3_date] DATE NULL,
        [fp3_time] NVARCHAR(1000) NULL,
        [quali_date] DATE NULL,
        [quali_time] NVARCHAR(1000) NULL,
        [sprint_date] DATE NULL,
        [sprint_time] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'silver.results', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[results] (
        [resultId] INT NULL,
        [raceId] INT NULL,
        [driverId] INT NULL,
        [constructorId] INT NULL,
        [number] INT NULL,
        [grid] INT NULL,
        [position] INT NULL,
        [positionText] NVARCHAR(1000) NULL,
        [positionOrder] INT NULL,
        [points] DECIMAL(10,3) NULL,
        [laps] INT NULL,
        [time] NVARCHAR(1000) NULL,
        [milliseconds] BIGINT NULL,
        [fastestLap] INT NULL,
        [rank] INT NULL,
        [fastestLapTime] NVARCHAR(1000) NULL,
        [fastestLapSpeed] DECIMAL(10,3) NULL,
        [statusId] INT NULL
    );
END;
GO

IF OBJECT_ID(N'silver.pit_stops', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[pit_stops] (
        [raceId] INT NULL,
        [driverId] INT NULL,
        [stop] INT NULL,
        [lap] INT NULL,
        [time] NVARCHAR(1000) NULL,
        [duration] NVARCHAR(1000) NULL,
        [milliseconds] BIGINT NULL
    );
END;
GO

IF OBJECT_ID(N'silver.qualifying', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[qualifying] (
        [qualifyId] INT NULL,
        [raceId] INT NULL,
        [driverId] INT NULL,
        [constructorId] INT NULL,
        [number] INT NULL,
        [position] INT NULL,
        [q1] NVARCHAR(1000) NULL,
        [q2] NVARCHAR(1000) NULL,
        [q3] NVARCHAR(1000) NULL
    );
END;
GO

IF OBJECT_ID(N'silver.sprint_results', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[sprint_results] (
        [resultId] INT NULL,
        [raceId] INT NULL,
        [driverId] INT NULL,
        [constructorId] INT NULL,
        [number] INT NULL,
        [grid] INT NULL,
        [position] INT NULL,
        [positionText] NVARCHAR(1000) NULL,
        [positionOrder] INT NULL,
        [points] DECIMAL(10,3) NULL,
        [laps] INT NULL,
        [time] NVARCHAR(1000) NULL,
        [milliseconds] BIGINT NULL,
        [fastestLap] INT NULL,
        [fastestLapTime] NVARCHAR(1000) NULL,
        [statusId] INT NULL
    );
END;
GO

IF OBJECT_ID(N'silver.lap_times', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[lap_times] (
        [raceId] INT NULL,
        [driverId] INT NULL,
        [lap] INT NULL,
        [position] INT NULL,
        [time] NVARCHAR(1000) NULL,
        [milliseconds] BIGINT NULL
    );
END;
GO


IF OBJECT_ID(N'silver.status', N'U') IS NULL
BEGIN
    CREATE TABLE silver.[status] (
        [statusId] INT NULL,
        [status] NVARCHAR(1000) NULL
    );
END;
GO

