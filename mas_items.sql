CREATE TABLE [dbo].[mas_items]
(
	[item_id] BIGINT PRIMARY KEY IDENTITY, 
    [item_name] NCHAR(250) NOT NULL, 
    [short_name] NCHAR(100) NOT NULL, 
    [company_id] BIGINT NOT NULL, 
    [is_active] BIT NOT NULL, 
    [createdby_userid] BIGINT NOT NULL, 
    [createdon] DATETIME NOT NULL, 
    [updatedby_userid] BIGINT NOT NULL, 
    [updatedon] DATETIME NOT NULL,
    FOREIGN KEY (company_id) REFERENCES Company_Details(company_id),
    FOREIGN KEY (Createdby_userid) REFERENCES User_Details(User_id),
    FOREIGN KEY (Updatedby_userid) REFERENCES User_Details(User_id)

)
