# [What is the IoT](https://youtu.be/wL34vK-On3o)

The IoT is an ecosystem of interconnected things that cooperate to perform a task that a single component of the ecosystem is unable to perform alone or can only do worse  

A product is part of the IoT if it is a cooperating thing in the IoT ecosystem. 

Example of tasks are: prove a theory, build a model, change a process

To build a model or prove a theory you need to collect data from a multitude of things in order to 
have a statistical significant proof/model. A single thing would not suffice!

To change a process you usually need the coordinated action of a multitude of things. You cannot reduce the traffic/pollution in an area if only a single thing will act properly 

[![IMAGE ALT TEXT HERE](https://img.youtube.com/vi/wL34vK-On3o/0.jpg)](https://www.youtube.com/watch?v=wL34vK-On3o)

# IoT in a single picture

![](./assets/Iot1slide.jpg) 

# [How it works](https://youtu.be/uEsKZGOxNKw)

[![IMAGE ALT TEXT HERE](https://img.youtube.com/vi/uEsKZGOxNKw/0.jpg)](https://www.youtube.com/watch?v=uEsKZGOxNKw)


# [A nice example](https://youtu.be/QSIPNhOiMoE)

[![IMAGE ALT TEXT HERE](https://img.youtube.com/vi/QSIPNhOiMoE/0.jpg)](https://www.youtube.com/watch?v=QSIPNhOiMoE)


# [Iot Landscape 2016](http://mattturck.com/2016/03/28/2016-iot-landscape/) 

![](./assets/Internet-of-Things-2016.png) 

# Smart Object

A smart object is an object capable to sense data from the environment, elaborate and take decision on the acquired data, and finally to act into th environment by suitable actuator.

![Smart Object](./assets/NEST1.png  "Smart Object")

In this example the smart thermostat [NEST](https://nest.com/). A very basic intelligence into the thermostat could be 

> Switch on the heater when the temperature is below 15 degree

Notice that you already know how to implement such basic intelligene on [Arduino](https://www.arduino.cc/).

### Sense
```c
const int analogInPin = A0;  // Analog input pin that the potentiometer is attached to
	
int sensorValue = 0;        // value read from the pot
	
void setup() {
	  // initialize serial communications at 9600 bps:
	  Serial.begin(9600);
	}
	
void loop() {
	  // read the analog in value: ... SENSE
	  sensorValue = analogRead(analogInPin);
	
	  // print the results to the serial monitor:
	  Serial.print("sensor = ");
	  Serial.print(sensorValue);
	
	  // wait 2 milliseconds before the next loop
	  // for the analog-to-digital converter to settle
	  // after the last reading:
	  delay(2);
	}
	
```

	
![Arduino Sense](./assets/arduino_sense.png  "Arduino Sense")

### Think
> Switch on the heater when the temperature is below 15 degree

```c

const int analogInPin = A0;  // Analog input pin that the potentiometer is attached to
	
int sensorValue = 0;        // value read from the pot
	
void setup() {
	  // initialize serial communications at 9600 bps:
	  Serial.begin(9600);
	}
	
void loop() {
	  // read the analog in value: ... SENSE
	  sensorValue = analogRead(analogInPin);
	  
	  if (sensorValue <15) // THINK
	  {
	       ....
	  }
	
	  delay(2);
	}
```
### Act

```c
const int analogInPin = A0;  // Analog input pin that the potentiometer is attached to
const int analogOutPin = 9; // Analog output pin that the LED is attached to
	
int sensorValue = 0;        // value read from the pot
int outputValue = 0;        // value output to the PWM (analog out)
	
void setup() {
	  // initialize serial communications at 9600 bps:
	  Serial.begin(9600);
	}
	
void loop() {
	  // read the analog in value: ... SENSE
	  sensorValue = analogRead(analogInPin);
	   if (sensorValue > 15) // THINK
	  {
	    // map it to the range of the analog out:
	    outputValue = map(sensorValue, 0, 1023, 0, 255);
	    // change the analog out value: ... ACT
	    analogWrite(analogOutPin, outputValue);
	  }
	  delay(2);
	}
```	
![Arduino Act](./assets/arduino_act.png  "Arduino Act")

# Even Smarter

The slogan at [NEST](https://nest.com/) website says

>Meet the 3rd gen Nest Learning Thermostat

![Smarter Object](./assets/NEST2.png  "Smarter Object")

The ability of learning allow us to implement a smarter object capable to answer to questions like

>Switch on the heater when I feel cold.

# IoT: Connected Smart Objects

>Switch on the heater when I feel cold and pollution in Rome is less than ...

![Iot](./assets/NEST3.png  "Iot")

# Measuring is necessary to understand 

"When you can measure what you are speaking about and express it in numbers, you know something about it."Lord Kelvin, speaking to the Institution of Civil Engineers, May 3, 1883

![](./assets/kelvin.jpg) 


# A short digression on learning

![](./assets/machinelearning.jpg) 

![](./assets/classification.jpg) 

![](./assets/regression.jpg) 


