-- Appointments with Client and Agent Information:

SELECT 
    a.AppointmentID,
    a.AppointmentDate,
    a.AppointmentTime,
    a.Purpose,
    c.FirstName AS ClientFirstName,
    c.LastName AS ClientLastName,
    ag.FirstName AS AgentFirstName,
    ag.LastName AS AgentLastName
FROM 
    Appointment a
INNER JOIN 
    Client c ON a.ClientID = c.ClientID
INNER JOIN 
    Agent ag ON a.AgentID = ag.AgentID;



-- Lease Agreements with Property and Client Information:

SELECT 
    l.LeaseID,
    p.Address,
    p.City,
    p.State,
    p.ZipCode,
    c.FirstName AS ClientFirstName,
    c.LastName AS ClientLastName,
    l.LeaseStartDate,
    l.LeaseEndDate,
    l.MonthlyRent
FROM 
    LeaseAgreement l
INNER JOIN 
    Property p ON l.PropertyID = p.PropertyID
INNER JOIN 
    Client c ON l.ClientID = c.ClientID;


-- Transactions with Property and Agent Information:

SELECT 
    t.TransactionID,
    t.TransactionDate,
    t.Amount,
    t.PaymentStatus,
    p.Address,
    p.City,
    p.State,
    ag.FirstName AS AgentFirstName,
    ag.LastName AS AgentLastName
FROM 
    [Transaction] t
INNER JOIN 
    Property p ON t.PropertyID = p.PropertyID
INNER JOIN 
    Agent ag ON t.AgentID = ag.AgentID;


-- Payments for Transactions 

SELECT 
    pay.PaymentID,
    pay.PaymentDate,
    pay.PaymentMethod,
    pay.Amount,
    t.TransactionID
FROM 
    Payment pay
INNER JOIN 
    [Transaction] t ON pay.TransactionID = t.TransactionID;


-- Maintenance Requests with Property and Client Information

SELECT 
    mr.RequestID,
    mr.RequestDate,
    mr.Status,
    mr.Description,
    p.Address,
    p.City,
    p.State,
    c.FirstName AS ClientFirstName,
    c.LastName AS ClientLastName
FROM 
    MaintenanceRequest mr
INNER JOIN 
    Property p ON mr.PropertyID = p.PropertyID
INNER JOIN 
    Client c ON mr.ClientID = c.ClientID;


-- Comments with Client, Agent, and Property Information:

SELECT 
    cm.CommentID,
    cm.CommentText,
    cm.CommentDate,
    c.FirstName AS ClientFirstName,
    c.LastName AS ClientLastName,
    ag.FirstName AS AgentFirstName,
    ag.LastName AS AgentLastName,
    p.Address,
    p.City,
    p.State
FROM 
    Comments cm
INNER JOIN 
    Client c ON cm.ClientID = c.ClientID
INNER JOIN 
    Agent ag ON cm.AgentID = ag.AgentID
INNER JOIN 
    Property p ON cm.PropertyID = p.PropertyID;



-- Admin Activity Log with Admin Information:

SELECT 
    al.LogID,
    al.Action,
    al.Timestamp,
    a.FirstName AS AdminFirstName,
    a.LastName AS AdminLastName,
    a.Email AS AdminEmail
FROM 
    AdminActivityLog al
INNER JOIN 
    Admin a ON al.AdminID = a.AdminID;


-- Documents for Transactions with Property Information:

SELECT 
    d.DocumentID,
    d.DocumentType,
    d.FilePath,
    d.UploadDate,
    p.Address,
    p.City,
    p.State
FROM 
    Documents d
INNER JOIN 
    Property p ON d.PropertyID = p.PropertyID
INNER JOIN 
    [Transaction] t ON d.TransactionID = t.TransactionID;


-- Inspection Details with Property and Agent Information:

SELECT 
    i.InspectionID,
    i.InspectionDate,
    i.InspectionTime,
    i.Notes,
    p.Address,
    p.City,
    p.State,
    ag.FirstName AS AgentFirstName,
    ag.LastName AS AgentLastName
FROM 
    Inspection i
INNER JOIN 
    Property p ON i.PropertyID = p.PropertyID
INNER JOIN 
    Agent ag ON i.AgentID = ag.AgentID;



-- User Accounts with Roles:

SELECT 
    ua.UserID,
    ua.Username,
    ur.RoleName
FROM 
    UserAccounts ua
INNER JOIN 
    UserRoles ur ON ua.RoleID = ur.RoleID;





