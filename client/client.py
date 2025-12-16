from bottle import Bottle, run, template, request, redirect, TEMPLATE_PATH
import requests
import json

TEMPLATE_PATH.insert(0, "./client/templates")

print("LOAD TEMPLATE DARI:", TEMPLATE_PATH)
app = Bottle()

appType = "Web Service"

# INDEX
@app.route('/')
def index():
    return template('index', appType=appType)

# CREATE
@app.get('/createcar')
def createcar():
    return template('createcar', appType=appType)

@app.post('/createcarsave')
def createcarsave():
    datacar = {
        "carname": request.forms.get('carName'),
        "carbrand": request.forms.get('carBrand'),
        "carmodel": request.forms.get('carModel'),
        "carprice": request.forms.get('carPrice')
    }

    requests.post("http://localhost:5012/cars", json=datacar)
    return redirect('/readcar')

# READ
@app.get('/readcar')
def readcar():
    response = requests.get("http://localhost:5012/cars")
    rows = response.json()
    return template('readcar', rows=rows, appType=appType)

# UPDATE
@app.get('/updatecar')
def updatecar():
    return template('updatecar', message="", appType=appType)

@app.post('/updatecar')
def updatecar_save():
    payload = {
        "id": request.forms.get("carId"),
        "carname": request.forms.get("carName"),
        "carbrand": request.forms.get("carBrand"),
        "carmodel": request.forms.get("carModel"),
        "carprice": request.forms.get("carPrice")
    }

    response = requests.put("http://localhost:5012/cars", json=payload)
    msg = response.json().get("message", "Updated.")
    return template('updatecar', message=msg, appType=appType)

# DELETE
@app.get('/deletecar')
def deletecar():
    return template('deletecar', appType=appType)

@app.post('/deletecarsave')
def deletecarsave():
    payload = {"id": request.forms.get("carId")}
    requests.delete("http://localhost:5012/cars", json=payload)
    return redirect('/readcar')

# SEARCH
@app.get('/searchcar')
def searchcar():
    keyword = request.query.q or ""
    datas = []

    if keyword:
        response = requests.get(f"http://localhost:5012/cars/search?q={keyword}")
        datas = response.json()

    return template('searchcar', keyword=keyword, datas=datas, appType=appType)

run(app, host='127.0.0.1', port=5011, reloader=True)