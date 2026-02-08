# schemas/item.py
from pydantic import BaseModel


class ItemBase(BaseModel):
    name: str
    description: str
    price: float
    on_offer: bool = True


class ItemCreate(ItemBase):
    pass


class ItemResponse(ItemBase):
    id: int

    class Config:
        orm_mode = True

class ItemUpdate(ItemBase):
    name: str =None
    description: str =None
    price: float =None
    on_offer: bool =None