
# A Reference Application

In this section we will consider a reference application with the following specifications:

## Specification


**thing layer specification** There is a thing with a temperature sensor. This sensor can produce a number between 0 an 1024. The thing is also equipped with a switch actuator, namely an actuator that can assume two possible values: on and off.  

**service layer specification** If the temperature of the sensor is above a give threshold (e.g. 500) then switch on the switch otherwise switch it off. The service layer should be accessible via a UI 

## STEP1: identify the URLs and HTTP methods

* sensor URL
* actuator URL
* service UI URL
* service URL

| URL       	| VALUE         | METHOD  |
| ------------- |---------------|---------|
| sensor URL    | t1/temperature 	| GET |
| actuator URL  | t1/switch      	| GET with paramert value=ON or value= OFF |
| service URL 	| t1/tempservice  | GET |
| service UI URL| t1/UI     		| GET |

## STEP2: Implementing the thing

![](./assets/t1.png) 

### implementing the temperature sensor

The function **rnd temperature** generates a random value between 0 and 1024 as follows:

```js
msg.payload=Math.round(1024*Math.random());
return msg;
```

### implementing the switch actuator

The function **Get the content of the parameter value** gets the content of the parameter value passed in the URL

```js
a = msg.req.query.value;
if (a=='ON') 
    msg.payload='ON';
else
    msg.payload='OFF';
return msg;
```

### testing the temperature sensor

If now we access the URL of the temperature sensor, http://localhost:1880/t1/temperature, we get a random value

### testing the switch actuator

If now we access the URL of the switch actuator, passing the parameter value=ON or value=OFF, namely http://localhost:1880/t1/switch?value=ON or http://localhost:1880/t1/switch?value=OFF, we get back respectively the values ON and OFF

## STEP2: Implementing the server


### getting the data from the temperature sensor

![](./assets/servert1_1.png) 

First of all we implement the resource to access the service with an **http in** block. Once we access this resource at the address http://localhost:1880/tempservice the message reaches the block **http request** named **GET request to the temperature** that indeed make a get to the URL of the temperature sensor that provides back a random number.

If instead I access the service at the address http://localhost:1880/ui and select the tab **temp service** I access the UI interface for the service.

![](./assets/servert1ui_1.png) 

When I click the button, I trigger the **http request** named **GET request to the temperature** as before, but in this case the result is shown in the UI 

### implementing the logic

In this particular case, the logic is extremely simple. We can use a **switch block**, that depending on the value of the temperature will send the message on flow 1 (temperature < 500) or flow 2 (otherwise). These messages can be see in the debug tab for the sake of debugging

![](./assets/servert1_2.png) 

![](./assets/servert1_3.png) 

### controlling the switch

We are now ready to remove the debug blocks and connect flow 1 to a an **http request** that switch on the switch calling a GET to the URL http://localhost:1880/t1/switch?valu=ON and flow 2  to a an **http request** that switch on the switch calling a GET to the URL http://localhost:1880/t1/switch?valu=OFF

![](./assets/servert1_4.png) 

Finally the result is shown in the UI in a text block named status 

![](./assets/servert1_5.png) 
![](./assets/servert1_6.png) 


# Another example

## Specification
An environment is equipped with two things. 

* thingA provides temperature and humidity sensors
* thingBB provides temperature and humidity sensors, a switch capable to control electronic equipments, and a sensor that returns the status of the switch (ie. ON/OFF)

Assume for the sake of simplicity that the temperature is a random number between 0 and 30 while the humidity is a random number between 0 and 100

We have to develop a service to:

1. Get the temperature and humidity readings from the things every X (e.g., 5) seconds
2. If the temperatures of thingA and thingBB are above a threshold Y (e.g., 20) then switch on the switch on thingBB
3. Get the status of the switch on thingBB and make it accessible via the server
4. Provide a visual interface (a GUI) to plot the readings in 1
5. Provide a GUI to set the threshold in 2
6. Provide a GUI to visualize the status in 3

## STEP1: identify the URLs and HTTP methods

* thingA: thingA/temperature GET, thingA/humidity GET
* thingBB: thingBB/temperature GET, thingBB/humidity GET, thingBB/switch POST {'value':'ON', 'value':'OFF'}, thingBB/switch GET
* server: serverABB/switch

## STEP2: Implementing the things

### thingA

![](./assets/thingA.png) 

the function rnd temperature is as follows (similarly the rnd humidity)

```js
msg.payload=30*Math.random();
return msg;
```

before proceeding test the function at http://localhost:1880/thingA/temperature you should get something like the following picture

![](./assets/testthing.png) 

### thingBB

![](./assets/thingBB.png) 

The functions to provide rnd temperature and humidity are as the ones in thingA. 

The purpose of the set msg.topic block is to identify the flow coming from the POST request in order to discriminate such flow from the one coming from the GET, and it is set as follows 

![](./assets/msg_topic.png) 

The function to set the status of the switch is described below

```js
var switch_status = context.get('valueofstatus')||'OFF';

if (msg.topic=="change_status") {
   context.set('valueofstatus',msg.req.body.value); 
   switch_status = context.get('valueofstatus');
}

msg.payload=switch_status;

return msg;
```

## STEP3: Implementing the server

The first implementation of the server, that collects the temperature readings every 5 seconds is trivial as depicted in the following picture

![](./assets/minimal_serverABB.png) 

A bit more advanced server is depicted in the following figure

![](./assets/server_logic.png) 

The core of the whole server is the function 

```js
var thingA = context.get('thingA')||0;
var thingBB = context.get('thingBB')||0;

if (msg.topic=="tempA") {
   context.set('thingA',msg.payload); 
}

if (msg.topic=="tempBB") {
   context.set('thingBB',msg.payload); 
}



if (thingA > 15 && thingBB > 15){
    msg.payload={value:"ON"};
}
else {
    msg.payload={value:"OFF"};
}

return msg;
```

![](./assets/server_ui.png) 

the results are available at http://localhost:1880/ui/#/1

![](./assets/server_ui_1.png) 

an there are only minor changes to the function in order to manage the threshold

```js
var thingA = context.get('thingA')||0;
var thingBB = context.get('thingBB')||0;
var threshold = context.get('threshold')||15;

if (msg.topic=="tempA") {
   context.set('thingA',msg.payload); 
}

if (msg.topic=="tempBB") {
   context.set('thingBB',msg.payload); 
}

if (msg.topic=="threshold") {
   context.set('threshold',msg.payload); 
}



if (thingA > threshold && thingBB > threshold){
    msg.payload={value:"ON"};
}
else {
    msg.payload={value:"OFF"};
}

return msg;
```