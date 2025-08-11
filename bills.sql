CREATE TABLE [dbo].[bills]
(
	[bill_id] BIGINT PRIMARY KEY IDENTITY, 
    [company_id] BIGINT NOT NULL, 
    [item_id] BIGINT NOT NULL, 
    [quantity] INT NOT NULL, 
    [discount] INT NOT NULL, 
    [total_amount] DECIMAL(6, 2) NOT NULL, 
    [createdby_userid] BIGINT NOT NULL, 
    [createdon] DATETIME NOT NULL, 
    [updatedby_userid] BIGINT NOT NULL, 
    [updatedon] DATETIME NOT NULL
    FOREIGN KEY (item_id) REFERENCES mas_items(item_id),
    FOREIGN KEY (company_id) REFERENCES Company_Details(company_id),
    FOREIGN KEY (Createdby_userid) REFERENCES User_Details(User_id),
    FOREIGN KEY (Updatedby_userid) REFERENCES User_Details(User_id)
)
