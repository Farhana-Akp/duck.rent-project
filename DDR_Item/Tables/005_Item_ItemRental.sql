

CREATE TABLE Itm.ItemRental 
(
	Id				BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	ItemId			BIGINT NOT NULL,
	AmountPerHour	DECIMAL(18, 2),
	AmountPerDay	DECIMAL(18, 2),
	MinDays			INT,
	MaxDays			INT


	CONSTRAINT FK_ItemRental_Item
	FOREIGN KEY(ItemId)
	REFERENCES Itm.Item(Id)
	ON DELETE CASCADE

  
)







