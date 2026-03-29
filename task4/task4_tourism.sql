
IF DB_ID(N'TourismWeb') IS NOT NULL
BEGIN
    ALTER DATABASE TourismWeb SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE TourismWeb;
END
GO

CREATE DATABASE TourismWeb;
GO

USE TourismWeb;
GO

CREATE TABLE Countries (
    CountryID INT IDENTITY(1,1) PRIMARY KEY,
    CountryName NVARCHAR(100) NOT NULL UNIQUE,
    VisaRequired BIT NOT NULL DEFAULT 0
);
GO

CREATE TABLE Tours (
    TourID INT IDENTITY(1,1) PRIMARY KEY,
    CountryID INT NOT NULL,
    TourName NVARCHAR(150) NOT NULL,
    DurationDays INT NOT NULL CHECK (DurationDays > 0),
    Price DECIMAL(10,2) NOT NULL CHECK (Price >= 0),
    Description NVARCHAR(500) NULL,
    CONSTRAINT FK_Tours_Countries FOREIGN KEY (CountryID)
        REFERENCES Countries(CountryID)
);
GO

INSERT INTO Countries (CountryName, VisaRequired) VALUES
(N'Турция', 0),
(N'Италия', 1),
(N'Египет', 0);
GO

INSERT INTO Tours (CountryID, TourName, DurationDays, Price, Description) VALUES
(1, N'Анталия Стандарт', 7, 45000.00, N'Пляжный отдых и трансфер'),
(2, N'Рим Экскурсионный', 5, 68000.00, N'Экскурсии по историческому центру'),
(3, N'Шарм-эль-Шейх Комфорт', 10, 52000.00, N'Отель, море, страховка');
GO
