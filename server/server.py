from bottle import Bottle, run, request, response
from peewee import *
import json

app = Bottle()

db = SqliteDatabase('carsweb.db')

class BaseModel(Model):
    class Meta:
        database = db

class TBCarsWeb(BaseModel):
    carname = TextField()
    carbrand = TextField()
    carmodel = TextField()
    carprice = TextField()
db.connect()
db.create_tables([TBCarsWeb])

# HOME
@app.get('/')
def home():
    return "Server Ready (Bottle Web Service Running)"

# READ (GET)
@app.get('/cars')
def get_cars():
    rows = TBCarsWeb.select()
    data = [{
        "id": row.id,
        "carname": row.carname,
        "carbrand": row.carbrand,
        "carmodel": row.carmodel,
        "carprice": row.carprice
    } for row in rows]

    response.content_type = 'application/json'
    return json.dumps(data)

# CREATE (POST)
@app.post('/cars')
def create_car():
    data = request.json
    TBCarsWeb.create(
        carname=data.get("carname"),
        carbrand=data.get("carbrand"),
        carmodel=data.get("carmodel"),
        carprice=data.get("carprice")
    )
    response.content_type = 'application/json'
    return json.dumps({"message": "Car created"})

# UPDATE (PUT)
@app.put('/cars')
def update_car():
    data = request.json
    car_id = data.get("id")

    TBCarsWeb.update(
        carname=data.get("carname"),
        carbrand=data.get("carbrand"),
        carmodel=data.get("carmodel"),
        carprice=data.get("carprice")
    ).where(TBCarsWeb.id == car_id).execute()

    response.content_type = 'application/json'
    return json.dumps({"message": "Car updated"})

# DELETE (DELETE)
@app.delete('/cars')
def delete_car():
    data = request.json
    car_id = data.get("id")

    TBCarsWeb.delete().where(TBCarsWeb.id == car_id).execute()

    response.content_type = 'application/json'
    return json.dumps({"message": "Car deleted"})

# SEARCH
@app.get('/cars/search')
def search_car():
    keyword = request.query.q or ""
    rows = TBCarsWeb.select().where(TBCarsWeb.carname.contains(keyword))

    data = [{
        "id": row.id,
        "carname": row.carname,
        "carbrand": row.carbrand,
        "carmodel": row.carmodel,
        "carprice": row.carprice
    } for row in rows]

    response.content_type = 'application/json'
    return json.dumps(data)

run(app, host="127.0.0.1", port=5012, reloader=True)