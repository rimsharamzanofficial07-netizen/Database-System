/*
6: Show name, a bonus_status column using NVL2 (or equivalent) and a contact column using COALESCE with the text 'No contact' as the last choice.
Attach a screenshot of the query and its output.
*/

SELECT
    name,
    IF(comission IS NOT NULL, 'Has Bonus', 'No Bonus') AS bonus_status,
    COALESCE(mobile, phone, 'No contact') AS contact
FROM staff;
