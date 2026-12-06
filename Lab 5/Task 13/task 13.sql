/*
Overlapping subtype. A doctor sometimes also works as a technician. Explain in three or four sentences whether the design in Section 6.1 allows this, which rows you would add, and what you would change in the CHECK constraint or table design. Attach a screenshot of any INSERT statements you tested.
*/

INSERT INTO Technician
    (staff_id, lab_area, equipment_certified, shift)
VALUES
    (1, 'Radiology', 'Y', 'Day')
ON DUPLICATE KEY UPDATE staff_id = staff_id;

SELECT * FROM Staff WHERE staff_id = 1;

SELECT * FROM Doctor WHERE staff_id = 1;

SELECT * FROM Technician WHERE staff_id = 1;
