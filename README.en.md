# Transporte Manints · Freight management

[Español](README.md) · **English** · [简体中文](README.zh-Hans.md)

An Advanced Databases course project that follows freight requests from the first quote to trip settlement. Spring Boot serves the web interface and REST API. PostgreSQL handles business rules, transactions, permissions, and auditing, and Neo4j stores a separate model of Colombia’s road network.

## Business workflow

- Sales connects orders, quotes, and payments with warehouses and suppliers. Confirming payment and updating the quote are a single transaction.
- Operations manages manifests, drivers, equipment, and trip settlement. The database checks license, capacity, and availability.
- Role-based work queues expose only the permitted actions and reports. The web API does not automatically calculate routes from the Neo4j graph.

## Run locally

Install JDK 17 or later (the project is developed with 21), Maven, and PostgreSQL with `unaccent`, `createdb`, and `psql`. Run these commands from the repository root to prepare a new database and launch the application:

```sh
createdb -U postgres manints_pruebas
psql -X -U postgres -d manints_pruebas -v ON_ERROR_STOP=1 -f sql/00_instalar.sql
export TRANSPORTE_DB_URL='jdbc:postgresql://127.0.0.1:5432/manints_pruebas?currentSchema=public'
cd API
mvn spring-boot:run
```

Open [localhost:8080](http://127.0.0.1:8080/). Use the test users created by the installation script. The original README explains role assignment, database settings, and demo accounts.

## Demo, tests, and documentation

From the repository root, run the demonstration and integration tests. If browser dependencies are installed, add `--interfaz` to check the web flow.

```sh
python3 API/tests/demostracion.py
python3 API/tests/integracion.py
```

- [Local demo guide](API/GUIA_DEMOSTRACION.md) and [integration test guide](API/GUIA_PRUEBAS.md)
- [REST API](API/README.md), [payment transaction](docs/TRANSACCION.md), and [relational model](docs/MODELO.md)
- [Neo4j road network](NOSQL/README.md), [test evidence](docs/evidencias/README.md), and [extended final report (PDF)](docs/entrega-final/EntregaFinal_Ampliada.pdf)
