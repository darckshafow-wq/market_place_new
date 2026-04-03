import sys
sys.path.append("/home/darck/projet/backend_market_piece")

from back.app.data.database import SessionLocal, init_db
from back.app.models.user_pg import User
from back.app.models.stand_pg import Stand
from back.app.service.auth_service import signup
from back.app.models.product_mongo import create_product
import csv

def run():
    init_db()
    db = SessionLocal()
    try:
        with open('/home/darck/projet/backend_market_piece/data/dummy_data.csv', 'r') as f:
            reader = csv.DictReader(f)
            for row in reader:
                email = row['user_email']
                password = row['user_password']
                role = row['user_role']
                
                # Check user
                user = db.query(User).filter(User.email == email).first()
                if not user:
                    user = signup(email, password, db, role=role)
                
                # Check stand
                stand_title = row['stand_name']
                stand_desc = row['stand_description']
                stand = db.query(Stand).filter(Stand.name == stand_title).first()
                if not stand:
                    stand = Stand(name=stand_title, description=stand_desc, owner_id=user.id)
                    db.add(stand)
                    db.commit()
                    db.refresh(stand)
                
                # Create product
                p_name = row['product_name']
                p_price = float(row['product_price'])
                p_stock = int(row['product_stock'])
                p_desc = row['product_description']
                create_product(p_name, p_price, p_stock, stand.id, p_desc)
                print(f"Inserted user: {email}, stand: {stand_title}, product: {p_name}")
        
        print("CSV Seeding done successfully.")
    except Exception as e:
        print(f"Error during CSV seeding: {e}")
        db.rollback()
    finally:
        db.close()

if __name__ == '__main__':
    run()
