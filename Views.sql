use Real_Estate_Management_System;

CREATE VIEW ClientAppointments AS
SELECT c.FirstName AS ClientFirstName, c.LastName AS ClientLastName, a.*
FROM Client c
INNER JOIN Appointment a ON c.ClientID = a.ClientID;

select * from ClientAppointments

CREATE VIEW AgentProperties AS
SELECT a.FirstName AS AgentFirstName, a.LastName AS AgentLastName, p.*
FROM Agent a
INNER JOIN Property p ON a.AgentID = p.AgentID;

select * from AgentProperties


CREATE VIEW PropertyComments AS
SELECT p.Address, c.*
FROM Property p
INNER JOIN Comments c ON p.PropertyID = c.PropertyID;

select * from PropertyComments


CREATE VIEW vw_PropertyTypes AS
SELECT PropertyTypeID, TypeName, Description
FROM PropertyType;

select * from PropertyType


CREATE VIEW vw_AppointmentDetails AS
SELECT 
    a.AppointmentID,
    a.AppointmentDate,
    a.AppointmentTime,
    a.Purpose,
    c.ClientName, 
    ag.AgentName
FROM 
    Appointment a
JOIN 
    Client c ON a.ClientID = c.ClientID
JOIN 
    Agent ag ON a.AgentID = ag.AgentID;



CREATE VIEW vw_AppointmentDetails AS
SELECT 
    a.AppointmentID,
    a.AppointmentDate,
    a.AppointmentTime,
    a.Purpose,
    CONCAT(c.FirstName, ' ', c.LastName) AS ClientName, -- Concatenate FirstName and LastName with a space in between
    ag.FirstName AS AgentFirstName,
    ag.LastName AS AgentLastName
FROM 
    Appointment a
JOIN 
    Client c ON a.ClientID = c.ClientID
JOIN 
    Agent ag ON a.AgentID = ag.AgentID;


select * from vw_AppointmentDetails






