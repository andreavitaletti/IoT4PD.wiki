# A Reference Architecture

A reference Architecture for the Web of Thing is shown in the following picture

![](./assets/reference_arch.jpg) 

This architecture is made of 3 interacting layers.

## The Client Layer

This is the layer of the actor requesting a service. Each service in the underlying layers is a specific resource that can be accessed using its specific URL. In other words, each service is uniquely identified by an URL. 

In general, the client can access a UI service capable to show the data and/or to provide buttons (sliders etc.) to control devices or trigger actions. In node-red the UI interface is available at http://address-of-node-red:1880/ui (usually, in local implementations http://localhost:1880/ui).


Alternatively, the client can access a specific service on its URL. As an example  http://address-of-node-red:1880/irrigator can be the URL of a service that switch on/off an irrigator if the soil humidity is above/below a given threshold. These services are implemented in the Server layer described below. 

## The Server Layer

The Server is in charge of implementing the services requested by the client. In the context of the IoT, such services require to access the resources of some things, namely their sensors and actuators. Furthermore, in many cases, in order to distill useful information for the users, the implemented service needs to access others services on the cloud. In the irrigator example we introduced before, the irrigation time could be adjusted depending on the meteo forecast. To this purpose, the server has to a) get the current condition of the soil from the thing, b) get the meteo forecast from a service on the web, c) compute the most suitable irrigation time on the basis of the information collected from the things and the meteo service,  c) control the irrigation time sending suitable commands to the things.

## The Thing Layer

As observed before, we are interested in services that interacts with the resources on the things. In this layer, each thing will offer a number of resources, both in terms of sensors (e.g. soil, temperature, humidity, proximity etc.) and actuators (e.g. switch, motor, lights etc.). In general, these resources provide data to the services (the sensors) and receive commands from the service (the actuators). 