-- How many loyalty account holders are there in each tier? Show the tier and the count.
-- Bronze 47, Silver 21, Gold 4
-- Show each order's ID next to the name of the restaurant it came from.
   SELECT o.order_id, r.name FROM orders o JOIN restaurants r ON o.restaurant_id = r.restaurant_id;
-- Show each menu item's name next to its restaurant's name.
   SELECT m.name, r.name FROM menu_items m JOIN restaurants r ON m.restaurant_id = r.restaurant_id;
-- Show each loyalty account's tier next to the customer's name.
   SELECT l.tier, c.name FROM loyalty_accounts l JOIN customers c ON l.customer_id = c.customer_id;
-- List all orders from Italian restaurants, newest first.
   SELECT * FROM orders o JOIN restaurants r ON o.restaurant_id = r.restaurant_id WHERE r.cuisine = 'Italian' ORDER BY o.order_time DESC;
-- Show every reward transaction with the reward's name instead of its ID.
   
-- How many menu items does each restaurant offer? Show the restaurant's name.

-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
