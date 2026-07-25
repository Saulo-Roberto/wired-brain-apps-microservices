# \# Evidencias de funcionamiento — Trabajo Autónomo P2



#### \## Integrantes



\- Gustavo Acosta

\- Saulo Caceres



##### \## Evidencias realizadas



1\. `01\_servicios\_docker\_healthy.png`  

&#x20;  Servicios de Docker Compose ejecutándose correctamente y con estado saludable.



2\. `02\_aplicacion\_web.png`  

&#x20;  Aplicación Wired Brain Coffee disponible en `http://localhost:8080`.



3\. `03\_products\_api.png`  

&#x20;  Products API mostrando los productos Espresso, Americano y Flat White.



4\. `04\_stock\_producto\_1.png`  

&#x20;  Stock del producto 1: 600 unidades.



5\. `05\_stock\_producto\_2.png`  

&#x20;  Stock del producto 2: 400 unidades.



6\. `06\_stock\_producto\_3.png`  

&#x20;  Stock del producto 3: 750 unidades.



7\. `07\_prometheus\_inicio.png`  

&#x20;  Interfaz principal de Prometheus disponible en el puerto 9090.



8\. `08\_prometheus\_targets\_up.png`  

&#x20;  Targets `products-api`, `stock-api` y `web` en estado UP.



9\. `09\_prometheus\_consulta\_up.png`  

&#x20;  Consulta PromQL `up` con resultado 1 para los tres servicios monitoreados.



10\. `10\_logs\_microservicios.png`  

&#x20;   Logs de comunicación entre Products API, Stock API y la aplicación web.



11\. `11\_docker\_desktop\_contenedores.png`  

&#x20;   Contenedores del sistema ejecutándose desde Docker Desktop.

#### \## Resultado



La arquitectura fue desplegada correctamente mediante Docker Compose. Los microservicios se comunicaron dentro de redes Docker, utilizaron PostgreSQL para la persistencia y fueron monitoreados mediante Prometheus.

