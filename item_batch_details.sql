CREATE TABLE [dbo].[item_batch_details]
(
	[batch_id] BIGINT PRIMARY KEY IDENTITY, 
    [batch_number] NCHAR(150) NOT NULL, 
    [company_id] BIGINT NOT NULL, 
    [item_id] BIGINT NOT NULL, 
    [quanity] INT NOT NULL, 
    [quantity_price] DECIMAL(6, 4) NOT NULL, 
    [isactive] BIT NOT NULL, 
    [createdby_userid] BIGINT NOT NULL, 
    [createdon] DATETIME NOT NULL, 
    [updatedby_userid] BIGINT NOT NULL, 
    [updatedon] DATETIME NOT NULL,
    FOREIGN KEY (item_id) REFERENCES mas_items(item_id),
    FOREIGN KEY (company_id) REFERENCES Company_Details(company_id),
    FOREIGN KEY (Createdby_userid) REFERENCES User_Details(User_id),
    FOREIGN KEY (Updatedby_userid) REFERENCES User_Details(User_id)
)
