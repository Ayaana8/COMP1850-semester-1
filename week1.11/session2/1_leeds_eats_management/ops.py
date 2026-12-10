"""Operations: keeping orders moving between restaurants, drivers and customers.

Main tables: orders, restaurants, drivers, menu_items.
"""

# You can use this in the form: ask_int("Please enter the customer id: ") and it will gather the user input safely for you
from db import ask_int

import sqlite3

def restaurants_with_no_orders(conn):
    """List every restaurant that has never received an order.

    Shows each restaurant's ID and name, sorted by name. If there are none,
    says so instead of printing an empty list.

    FINISHED: use this as a model for the others.
    """
    query = """
        SELECT r.restaurant_id, r.name
        FROM restaurants r
        LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
        WHERE o.order_id IS NULL
        ORDER BY r.name;
    """
    rows = conn.execute(query).fetchall()

    if not rows:
        print("Every restaurant has had at least one order.")
        return

    print(f"{len(rows)} restaurant(s) with no orders:")
    for restaurant_id, name in rows:
        print(f"  {restaurant_id:>4}  {name}") # :>4 is a formatter which makes sure the id is always padded to 4 wide - useful for displaying IDs :)


def busiest_restaurants(conn):
    """Show the 5 restaurants with the most orders.

    Shows each restaurant's name and number of orders, busiest first.
    """

    query = """
    SELECT r.name, COUNT(o.order_id)
    FROM restaurants r
    JOIN orders o
    ON o.restaurant_id = r.restaurant_id
    GROUP BY r.name
    ORDER BY COUNT(o.order_id) DESC
    LIMIT 5;
    """

    rows = conn.execute(query).fetchall()
    
    print(f"The 5 restaurants with the most orders:")
    for name, orders in rows:
        print(f"  {name} : {orders}")
    


def orders_waiting_for_a_driver(conn):
    """List the orders that don't have a driver yet.

    Shows the order ID, the restaurant's name and the order time, oldest
    first, so the longest-waiting orders are at the top.
    """

    query = """
    SELECT o.order_id, r.name, o.order_time
    FROM orders o
    JOIN restaurants r 
    ON o.restaurant_id = r.restaurant_id
    LEFT JOIN drivers d
    ON o.driver_id = d.driver_id
    WHERE d.driver_id IS NULL
    ORDER BY o.order_time ASC;
    """

    rows = conn.execute(query).fetchall()

    if not rows:
        print("Every order has been assigned a driver.")
        return
    
    print(f"{len(rows)} order(s) with no driver:")
    for order_id, name, order_time in rows:
        print(f"  {order_id:>4}  {name:>20} || Placed at: {order_time}")



def assign_driver(conn):
    """Assign a driver to an order.

    Asks for an order ID and a driver ID, updates the order and saves the
    change. Confirms it worked. If the order or driver doesn't exist, tells
    the user instead of crashing.
    """

    order_id = input("Enter order ID:  ")
    driver_id = input("Enter driver ID:  ")

    query = """
    UPDATE orders
    SET driver_id = ?
    WHERE order_id = ?;
    """

    try:
        if conn.execute(query, (driver_id, order_id)).rowcount == 0:
            print("The order or driver doesn't exist")
        else:
            conn.execute(query, (driver_id, order_id))
            conn.commit()
            print(f"Driver {driver_id} has been assigned to order {order_id}")

    except sqlite3.IntegrityError as error:
        conn.rollback()
        print(f"The database refused it: {error}")

    



def mark_delivered(conn):
    """Set an order's status to delivered.

    Asks for an order ID, updates it and saves the change. If no order has
    that ID, tells the user nothing was changed.
    """

    order_id = input("Enter order ID:  ")

    query = """
    UPDATE orders
    SET status = "delivered"
    WHERE order_id = ?;
    """

    try:
        if conn.execute(query, (order_id)).rowcount == 0:
            print("The order or driver doesn't exist")
        else:
            conn.execute(query, (order_id))
            conn.commit()
            print(f"The status of order {order_id} has been changed to delivered")

    except sqlite3.IntegrityError as error:
        conn.rollback()
        print(f"The database refused it: {error}")


def add_menu_item(conn):
    """Add a new dish to a restaurant's menu.

    Asks for the restaurant ID, the dish name, the price and whether it's
    vegetarian. Adds the dish, saves it and shows its new item ID. If the
    restaurant doesn't exist or the price isn't above 0, tells the user.
    """

    restaurant_id = input("Enter the restaurant ID:  ")
    name = input("Enter the dish name:  ")
    price = input("Enter the price:  ")
    is_vegetarian = input("Is the dish vegetarian? (Enter 1 for yes and 0 for no)")

    query = """
    INSERT INTO menu_items(restaurant_id, name, price, is_vegetarian)
    VALUES(?,?,?,?)
    """

    try:
        if int(price) < 0:
            print("The price must be above 0")
        elif conn.execute(query, (restaurant_id, name, price, is_vegetarian)).rowcount == 0:
            print("The restaurant doesn't exist")
        else:
            conn.execute(query, (restaurant_id, name, price, is_vegetarian))
            conn.commit()
            print(f"The menu item {name} has been added")
    
    except sqlite3.IntegrityError as error:
        conn.rollback()
        print(f"The database refused it: {error}")



MENU = [
    ("Restaurants with no orders", restaurants_with_no_orders),
    ("Busiest restaurants", busiest_restaurants),
    ("Orders waiting for a driver", orders_waiting_for_a_driver),
    ("Assign a driver to an order", assign_driver),
    ("Mark an order as delivered", mark_delivered),
    ("Add a menu item", add_menu_item),
]
