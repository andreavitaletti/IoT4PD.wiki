# A Reference Application

## Specification
An environment is equipped with three things. 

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