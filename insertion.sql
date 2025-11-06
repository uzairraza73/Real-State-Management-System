INSERT INTO Client (FirstName, LastName, Email, Phone)
VALUES
('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210'),
('Michael', 'Johnson', 'michael.johnson@example.com', '456-789-0123'),
('Emily', 'Williams', 'emily.williams@example.com', '789-012-3456'),
('David', 'Brown', 'david.brown@example.com', '321-654-9870');


Select* from Client ;


INSERT INTO Agent (FirstName, LastName, Email, Phone)
VALUES
('Alice', 'Johnson', 'alice.johnson@example.com', '111-222-3333'),
('Bob', 'Smith', 'bob.smith@example.com', '444-555-6666'),
('Carol', 'Williams', 'carol.williams@example.com', '777-888-9999'),
('Daniel', 'Jones', 'daniel.jones@example.com', '000-999-8888'),
('Eva', 'Brown', 'eva.brown@example.com', '333-444-5555');

SELECT* FROM Agent;

INSERT INTO PropertyType (TypeName, Description)
VALUES
('Apartment', 'A residential unit in a building'),
('House', 'A standalone residential structure'),
('Condo', 'A unit in a multi-unit building with shared common areas'),
('Commercial', 'A property used for business purposes'),
('Land', 'A plot of land available for development');
 
select * from PropertyType

INSERT INTO Property (AgentID, PropertyTypeID, Address, City, State, ZipCode)
VALUES
(1, 1, '123 Main St', 'Springfield', 'IL', '62701'),
(2, 2, '456 Oak Ave', 'Chicago', 'IL', '60601'),
(3, 3, '789 Pine Rd', 'Naperville', 'IL', '60563'),
(4, 4, '101 State St', 'Peoria', 'IL', '61602'),
(5, 5, '202 Green Ln', 'Champaign', 'IL', '61820');

select * from Property


INSERT INTO Appointment (ClientID, AgentID, AppointmentDate, AppointmentTime, Purpose)
VALUES
(1, 1, '2024-01-15', '10:00', 'Property Viewing'),
(2, 2, '2024-02-20', '14:00', 'Property Inquiry'),
(3, 3, '2024-03-10', '11:30', 'Lease Discussion'),
(4, 4, '2024-04-05', '16:00', 'Property Viewing');


select * from Appointment

INSERT INTO LeaseAgreement (PropertyID, ClientID, AgentID, LeaseStartDate, LeaseEndDate, MonthlyRent)
VALUES
(1, 1, 1, '2024-01-20', '2025-01-20', 1500.00),
(2, 2, 2, '2024-02-25', '2025-02-25', 1200.00),
(3, 3, 3, '2024-03-15', '2025-03-15', 2000.00),
(4, 4, 4, '2024-04-10', '2025-04-10', 1750.00);

select* from LeaseAgreement


INSERT INTO [Transaction] (ClientID, PropertyID, AgentID, TransactionDate, Amount, PaymentStatus)
VALUES
(1, 1, 1, '2024-01-15', 250000.00, 'Completed'),
(2, 2, 2, '2024-02-20', 180000.00, 'Pending'),
(3, 3, 3, '2024-03-10', 350000.00, 'Completed'),
(4, 4, 4, '2024-04-05', 150000.00, 'Pending');

select * from [Transaction]


INSERT INTO Payment (TransactionID, PaymentDate, PaymentMethod, Amount)
VALUES
(1, '2024-01-20', 'Bank Transfer', 250000.00),
(2, '2024-02-25', 'Credit Card', 180000.00),
(2, '2024-03-15', 'Cash', 350000.00),
(1, '2024-04-10', 'Bank Transfer', 150000.00);                   // error


INSERT INTO Inspection (PropertyID, AgentID, InspectionDate, InspectionTime, Notes)
VALUES
(1, 1, '2024-01-18', '09:00', 'Initial inspection before lease'),
(2, 2, '2024-02-22', '11:00', 'Inspection for potential buyers'),
(3, 3, '2024-03-12', '13:30', 'Annual maintenance inspection'),
(4, 4, '2024-04-08', '10:00', 'Final inspection before move-in'),
(5, 5, '2024-05-22', '15:00', 'Property review for upcoming sale');

select * from Inspection


INSERT INTO Documents (PropertyID, TransactionID, DocumentType, FilePath, UploadDate)
VALUES
(1, 1, 'Sales Contract', 'C:\\Documents\\contract_1001.pdf', '2024-12-01'),
(2, 2, 'Lease Agreement', 'C:\\Documents\\lease_1002.pdf', '2024-12-02'),
(3, 3, 'Inspection Report', 'C:\\Documents\\inspection_1003.pdf', '2024-12-03'),
(4, 4, 'Property Title', 'C:\\Documents\\title_1004.pdf', '2024-12-04');

select* from Documents;                   // error


INSERT INTO MaintenanceRequest (PropertyID, ClientID, RequestDate, Status, Description)
VALUES
(1, 1, '2024-01-25', 'Pending', 'Leaky faucet in the kitchen'),
(2, 2, '2024-02-28', 'In Progress', 'Broken window in the living room'),
(3, 3, '2024-03-18', 'Completed', 'Replaced air conditioning unit'),
(4, 4, '2024-04-15', 'Pending', 'Heating system malfunction');

select * from MaintenanceRequest

INSERT INTO UserRoles (RoleName)
VALUES
('Admin'),
('Agent'),
('Client'),
('Manager'),
('Support');

select * from UserRoles


INSERT INTO UserAccounts (Username, Password, RoleID)
VALUES
('admin1', 'adminpass123', 1),
('agent1', 'agentpass123', 2),
('client1', 'clientpass123', 3),
('manager1', 'managerpass123', 4),
('support1', 'supportpass123', 5);

select * from UserAccounts


INSERT INTO Admin (Username, Password, FirstName, LastName, Email, Phone)
VALUES
('admin1', 'adminpass123', 'Alice', 'Smith', 'admin1@example.com', '111-222-3333'),
('admin2', 'adminpass456', 'Bob', 'Jones', 'admin2@example.com', '444-555-6666'),
('admin3', 'adminpass789', 'Carol', 'Taylor', 'admin3@example.com', '777-888-9999'),
('admin4', 'adminpass101', 'Daniel', 'Brown', 'admin4@example.com', '000-999-8888'),
('admin5', 'adminpass202', 'Eva', 'Green', 'admin5@example.com', '333-444-5555');

select * from Admin


INSERT INTO Comments (ClientID, AgentID, PropertyID, CommentText, CommentDate)
VALUES
(1, 1, 1, 'Great property, would love to schedule a visit!', '2024-01-10 09:00:00'),
(2, 2, 2, 'The agent was very helpful and knowledgeable.', '2024-02-18 14:30:00'),
(3, 3, 3, 'The property was exactly as described. Very satisfied.', '2024-03-08 13:00:00'),
(4, 4, 4, 'Looking forward to moving in next month!', '2024-04-01 16:00:00');
 
select * from Comments


INSERT INTO AdminActivityLog (AdminID, Action, Timestamp)
VALUES
(1, 'Logged in', '2024-01-10 09:00:00'),
(2, 'Created new property listing', '2024-02-15 14:30:00'),
(3, 'Edited lease agreement', '2024-03-01 13:00:00'),
(4, 'Removed property from listings', '2024-04-10 16:00:00'),
(5, 'Updated client details', '2024-05-05 10:30:00');

select * from AdminActivityLog










