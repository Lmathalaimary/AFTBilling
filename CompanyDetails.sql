CREATE TABLE Company_Details (
    Company_id BIGINT PRIMARY KEY IDENTITY,
    Name NVARCHAR(50) NOT NULL,
    Address NVARCHAR(100),
    GST_Number NVARCHAR(50),
    PhoneNumber NVARCHAR(50),
    Createdby_userid BIGINT NOT NULL,
    Created_On DATE NOT NULL,
    Updatedby_userid BIGINT NULL,
    Updated_On DATE,
    Is_Active BIT NOT NULL,

    FOREIGN KEY (Createdby_userid) REFERENCES User_Details(User_id),
    FOREIGN KEY (Updatedby_userid) REFERENCES User_Details(User_id)
);
