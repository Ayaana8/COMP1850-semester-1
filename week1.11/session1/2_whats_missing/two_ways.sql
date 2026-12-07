-- Email 3
-- Which customers haven't opened an Eat Points account? I'd like their names and email addresses so we can invite them.

SELECT c.name, c.email
FROM customers c
LEFT JOIN loyalty_accounts l
ON c.customer_id = l.customer_id
WHERE l.customer_id IS NULL;

--

SELECT name, email
FROM customers 
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM loyalty_accounts
    WHERE customer_id IS NOT NULL
);




