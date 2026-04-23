# CS 3431
# For additional examples:
# https://www.psycopg.org/docs/usage.html#query-parameters

#  If psycopg2 is not installed, install it using pip installer :  
#     pip install psycopg2 (Windows)  
#  or pip3 install psycopg2 (Mac)
# 
#  If the installation of psycopg2 fails, try installing the binary. The binary is  a stand-alone package, not requiring a compiler or external libraries:
#     $ pip install psycopg2-binary  (Windows)
# or  $ pip3 install psycopg2-binary  (Mac)
#    
import json
import psycopg2
from contextlib import contextmanager
from dotenv import load_dotenv
import os

# Load environment variables from .env file (if used)
# load_dotenv() is a function from the python-dotenv package that loads environment variables from a .env file into the Python environment. 
load_dotenv()

# Database connection parameters
#TODO: update  username and password
psql_params = {
    "DB_NAME" : "tempdb",    # Make sure that "tempdb" database is already created in your PostgreSQL server.
    "DB_USER" : os.getenv("POSTGRES_USER"),  # get from environment variables
    "DB_PASSWORD" : os.getenv("POSTGRES_PASSWORD"), # get from environment variables
    "DB_HOST" : "localhost",  # or the IP address of your database server
    "DB_PORT" : "5432"  # Default PostgreSQL port
}
@contextmanager
def connect_psql(db_params):
    conn = None
    #connect to tempdb database on postgres server using psycopg2
    try:
        conn = psycopg2.connect(dbname=db_params["DB_NAME"],
                                user=db_params["DB_USER"],
                                password=db_params["DB_PASSWORD"],
                                host=db_params["DB_HOST"],
                                port=db_params["DB_PORT"])
        # Create a cursor object to execute SQL queries
        cursor = conn.cursor()
        print("Connected to PostgreSQL")

        # Yield cursor (execution pauses here, allowing the caller to use it)
        yield cursor

        # Commit transactions (if needed)
        conn.commit()

    except Exception as e:
        print(f"Database error: {e}")
        if conn:
            conn.rollback()  # Rollback in case of an error
    finally:
        if conn:
            cursor.close()
            conn.close()
            print("Connection closed")

# Execute a query to create a table
def create_query():
    with connect_psql(psql_params) as cursor:
        cursor.execute("""CREATE TABLE Cat (name VARCHAR PRIMARY KEY, 
                                       breed VARCHAR); """)
        print("Create table Cat!")

# Execute a query to insert a tuple
def insert_query(tuple):
    with connect_psql(psql_params) as cursor:
        cursor.execute("""INSERT INTO Cat (name, breed) VALUES (%s, %s)""",
                        tuple )
        print('Inserted {} to table Cat!'.format(tuple))

        
# Execute a select query
def select_query():
    with connect_psql(psql_params) as cursor:
        cursor.execute("""SELECT * FROM Cat WHERE breed = %s;""", ('Turkish Angora',) )
        return cursor.fetchall()
  
create_query()
insert_query(("Snow","Turkish Angora"))
insert_query(("Cookie","Maine Coon"))
print("Query result:", select_query())