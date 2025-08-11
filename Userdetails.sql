CREATE TABLE User_Details (
    User_id BIGINT PRIMARY KEY IDENTITY,
    Company_Id BIGINT NOT NULL,
    Name NVARCHAR(50),
    DOB DATE,
    Aadhar_Number NVARCHAR(50),
    Phone_Number NVARCHAR(50),
    Password NVARCHAR(50),
    Is_Active BIT
);
