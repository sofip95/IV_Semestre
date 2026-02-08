# services/item_service.py
from sqlalchemy.orm import Session
from app.repositories.item_repository import create_item, update_item_in_db, delete_item_in_db
from app.schemas.item import ItemCreate, ItemUpdate

def create_new_item(db: Session, item: ItemCreate):
    return create_item(db, item)

def update_item(db: Session, item_id: int, item: ItemUpdate):
    return update_item_in_db(db, item_id, item)

def delete_item(db: Session, item_id: int):
    return delete_item_in_db(db, item_id)