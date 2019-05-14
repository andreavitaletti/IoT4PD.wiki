# Internet on a Thing

Unfortunatelly [Arduino UNO](https://www.arduino.cc/) is not equipped with WiFi. You have either to buy a suitable shield or you can use the [nodeMCU](http://www.nodemcu.com/index_en.html). Among the possible nodemcu version we will use the ESP8266 NodeMCU **Amica** V2 Modulo ESP-12E WiFi Development Board for example available [here](https://www.amazon.it/AZDelivery-NodeMCU-esp8266-esp-12e-gratuito/dp/B06Y1LZLLY/ref=sr_1_1_sspa?__mk_it_IT=%C3%85M%C3%85%C5%BD%C3%95%C3%91&keywords=nodemcu+amica&qid=1557819030&s=gateway&sr=8-1-spons&psc=1). Please note that the same module is available on many online sites, select the most convenient one. 

>The Development Kit based on ESP8266, integrates GPIO, PWM, IIC, 1-Wire and ADC all in one board. 

![](./assets/nodemcu_pins.png) 

[How to set-up NodeMCU on Arduino IDE ](https://www.instructables.com/id/Quick-Start-to-Nodemcu-ESP8266-on-Arduino-IDE/) 

## Recall Reference Application: how to turn t1 into a real device

![](./assets/t1.png)



```c
#include <ESP8266WiFi.h>

const char* ssid = "*********";
const char* password = "*********";

const int AnalogIn  = A0;

int readingIn = 0;


int ledPin = 16; // GPIO16 D0 see 
WiFiServer server(80);

void setup() {
  Serial.begin(9600);
  delay(10);

  pinMode(ledPin, OUTPUT);
  digitalWrite(ledPin, LOW);

  // Connect to WiFi network
  Serial.println();
  Serial.println();
  Serial.print("Connecting to ");
  Serial.println(ssid);

  WiFi.begin(ssid, password);

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("");
  Serial.println("WiFi connected");

  // Start the server
  server.begin();
  Serial.println("Server started");

  // Print the IP address
  Serial.print("Use this URL to connect: ");
  Serial.print("http://");
  Serial.print(WiFi.localIP());
  Serial.println("/");

}

void loop() {


  // Check if a client has connected
  WiFiClient client = server.available();
  if (!client) {
    return;
  }

  // Wait until the client sends some data
  Serial.println("new client");
  while(!client.available()){
    delay(1);
  }

  // Read the first line of the request
  String request = client.readStringUntil('\r');
  Serial.println(request);
  client.flush();

  // Match the request

  int value = LOW;
  int led_status = 0;
  
  if (request.indexOf("/switch/?value=OFF") != -1)  {
    digitalWrite(ledPin, HIGH);
    Serial.println("OFF: Led HIGH");
    led_status = 1;
    value = HIGH;
  }
  if (request.indexOf("/switch/?value=ON") != -1)  {
    digitalWrite(ledPin, LOW);
    Serial.println("ON: Led LOW");
    value = LOW;
    led_status = 1;
  }

  if (request.indexOf("/temperature") != -1)  {
    //readingIn = analogRead(AnalogIn);
    readingIn = random(1024);
    Serial.println(readingIn);
  }


  // Return the response
  client.println("HTTP/1.1 200 OK");
  client.println("Content-Type: text/html");
  client.println(""); //  do not forget this one
  if (value==HIGH && led_status==1)
    client.println("OFF");
  if (value==LOW && led_status==1)
    client.println("ON");
  if (led_status == 0)
    client.println(readingIn);

  delay(1);
  Serial.println("Client disonnected");
  Serial.println("");

}
```
<!--
another example in which the Arduino code implements a tiny server

```c
#include <ESP8266WiFi.h>
 
const char* ssid = "******";
const char* password = "******";

const int AnalogIn  = A0;

int readingIn = 0;

 
int ledPin = 16; // GPIO16 D0 see 
WiFiServer server(80);
 
void setup() {
  Serial.begin(9600);
  delay(10);
 
  pinMode(ledPin, OUTPUT);
  digitalWrite(ledPin, LOW);
 
  // Connect to WiFi network
  Serial.println();
  Serial.println();
  Serial.print("Connecting to ");
  Serial.println(ssid);

  WiFi.begin(ssid, password);
 
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("");
  Serial.println("WiFi connected");
 
  // Start the server
  server.begin();
  Serial.println("Server started");
 
  // Print the IP address
  Serial.print("Use this URL to connect: ");
  Serial.print("http://");
  Serial.print(WiFi.localIP());
  Serial.println("/");

}
 
void loop() {


  // Check if a client has connected
  WiFiClient client = server.available();
  if (!client) {
    return;
  }
 
  // Wait until the client sends some data
  Serial.println("new client");
  while(!client.available()){
    delay(1);
  }
 
  // Read the first line of the request
  String request = client.readStringUntil('\r');
  Serial.println(request);
  client.flush();
 
  // Match the request
 
  int value = LOW;
  if (request.indexOf("/LED=ON") != -1)  {
    digitalWrite(ledPin, HIGH);
    Serial.println("Led HIGH");
    value = HIGH;
  }
  if (request.indexOf("/LED=OFF") != -1)  {
    digitalWrite(ledPin, LOW);
    Serial.println("Led LOW");
    value = LOW;
  }

  readingIn = analogRead(AnalogIn);
  Serial.println(readingIn);
 
// Set ledPin according to the request
//digitalWrite(ledPin, value);
 
  // Return the response
  client.println("HTTP/1.1 200 OK");
  client.println("Content-Type: text/html");
  client.println(""); //  do not forget this one
  client.println("<!DOCTYPE HTML>");
  client.println("<html>");
 
  client.print("Led pin is now: ");

 
  if(value == HIGH) {
    client.print("On");
  } else {
    client.print("Off");
  }
  client.println("<br><br>");
  
  readingIn = analogRead(AnalogIn);
  client.println("il valore della resistenza è:");
  client.println(readingIn);
  
  client.println("<br><br>");
  client.println("<a href=\"/LED=ON\"\"><button>Turn On </button></a>");
  client.println("<a href=\"/LED=OFF\"\"><button>Turn Off </button></a><br />");  
  client.println("</html>");
 
  delay(1);
  Serial.println("Client disonnected");
  Serial.println("");
  
}
```
-->
## Interacting with node-red

1. The first and most convenient thing you have to do is to activate a WiFi tethering on your mobile phone.
2. Set up the SSID (i.e. the name) and the password in the above Arduino code
3. Upload the code with the Arduino IDE
4. Open a Serial Monitor in Arduino IDE
5. Press the reset button on nodeMCU
6. you should get something similar to the picture below, in which the URL to connect to the thing is http://192.168.43.206/
![](./assets/serialmon.png) 
7. Connect your PC to the same network defined in 2
8. Now you can access the thing sensor at http://192.168.43.206/temperature and the actuator at http://192.168.43.206/switch/?value=ON or http://192.168.43.206/switch/?value=OFF
9. Finally use such URL in node-red

<!--
### Using Virtualbox
A convenient way to make your arduino device interacting with node-red is the following

1) Acitvate tetering on your mobile
2) Shut down the virtual machine
3) Change the network connection from *Host-only* Adapter to *Bridged Adapter*. *Be sure to use your WiFi Interface  connected with the tetering*
4) start the virtual machine
5) check the interface with ifconfig
6) start node-red
7) Connect from your mobile phone or PC in tetering

### Using Docker or a local installation
A convenient way to make your arduino device interacting with node-red is the following

1) Acitvate tetering on your mobile
2) Connect your  PC in tetering
3) Check the IP address of your PC
4) ....
-->

# Using MQTT

A convenient way to interact via MQTT with the NodeMCU is to exploit the [test.mosquitto.org](test.mosquitto.org) facilities and the [Android MQTT Dash](https://play.google.com/store/apps/details?id=net.routix.mqttdash)

![](./assets/mqtt.jpg) 

## Setup the tethering on your Android mobile phone

## Setup the MQTT Dash

## Upload the code on NodeMCU

```c
/*
 Basic ESP8266 MQTT example

 This sketch demonstrates the capabilities of the pubsub library in combination
 with the ESP8266 board/library.

 It connects to an MQTT server then:
  - publishes "hello world" to the topic "outTopic" every two seconds
  - subscribes to the topic "inTopic", printing out any messages
    it receives. NB - it assumes the received payloads are strings not binary
  - If the first character of the topic "inTopic" is an 1, switch ON the ESP Led,
    else switch it off

 It will reconnect to the server if the connection is lost using a blocking
 reconnect function. See the 'mqtt_reconnect_nonblocking' example for how to
 achieve the same result without blocking the main loop.

 To install the ESP8266 board, (using Arduino 1.6.4+):
  - Add the following 3rd party board manager under "File -> Preferences -> Additional Boards Manager URLs":
       http://arduino.esp8266.com/stable/package_esp8266com_index.json
  - Open the "Tools -> Board -> Board Manager" and click install for the ESP8266"
  - Select your ESP8266 in "Tools -> Board"

*/

#include <ESP8266WiFi.h>
#include <PubSubClient.h>

// Update these with values suitable for your network.
// Qui dovete mettere le credenziali del vostro AP su cellulare
// #########################################################
// 					INIZIO DA MODIFICARE
// #########################################################
const char* ssid = "*******";
const char* password = "*******";
// #########################################################
// 					FINE DA MODIFICARE
// #########################################################
/*
 * 
 * mosquitto_sub -h test.mosquitto.org -p 1883 -t 'outTopic' -v -d
 * mosquitto_pub -h test.mosquitto.org  -p 1883 -t 'inTopic' -m 0 -d
 */


const char* mqtt_server = "test.mosquitto.org";

WiFiClient espClient;
PubSubClient client(espClient);
long lastMsg = 0;
char msg[50];
int value = 0;
long randNumber;

void setup() {
  pinMode(BUILTIN_LED, OUTPUT);     // Initialize the BUILTIN_LED pin as an output
  Serial.begin(115200);
  setup_wifi();
  client.setServer(mqtt_server, 1883);
  client.setCallback(callback);
}

void setup_wifi() {

  delay(10);
  // We start by connecting to a WiFi network
  Serial.println();
  Serial.print("Connecting to ");
  Serial.println(ssid);

  WiFi.begin(ssid, password);

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println("");
  Serial.println("WiFi connected");
  Serial.println("IP address: ");
  Serial.println(WiFi.localIP());
}

void callback(char* topic, byte* payload, unsigned int length) {
  Serial.print("Message arrived [");
  Serial.print(topic);
  Serial.print("] ");
  for (int i = 0; i < length; i++) {
    Serial.print((char)payload[i]);
  }
  Serial.println();

  // Switch on the LED if an 1 was received as first character
  if ((char)payload[0] == '1') {
    digitalWrite(BUILTIN_LED, LOW);   // Turn the LED on (Note that LOW is the voltage level
    // but actually the LED is on; this is because
    // it is acive low on the ESP-01)
  } else {
    digitalWrite(BUILTIN_LED, HIGH);  // Turn the LED off by making the voltage HIGH
  }

}

void reconnect() {
  // Loop until we're reconnected
  while (!client.connected()) {
    Serial.print("Attempting MQTT connection...");
    // Attempt to connect
    if (client.connect("ESP8266Client")) {
      Serial.println("connected");
      // Once connected, publish an announcement...
      // client.publish("outTopicAndrea", "hello world");

// #########################################################
// 					INIZIO DA MODIFICARE
// #########################################################

      randNumber = random(100);
      snprintf (msg, 75, "%ld", randNumber);
      client.publish("outTopicAndrea", msg);
      // ... and resubscribe
      client.subscribe("inTopicAndrea");
// #########################################################
// 				FINE	DA MODIFICARE
// #########################################################
    } else {
      Serial.print("failed, rc=");
      Serial.print(client.state());
      Serial.println(" try again in 5 seconds");
      // Wait 5 seconds before retrying
      delay(5000);
    }
  }
}
void loop() {

  if (!client.connected()) {
    reconnect();
  }
  client.loop();
// #########################################################
// 					INIZIO DA MODIFICARE
// #########################################################
  long now = millis();
  if (now - lastMsg > 2000) {
    /*
    lastMsg = now;
    ++value;
    snprintf (msg, 75, "hello world #%ld", value);
    */
    lastMsg = now;
    randNumber = random(100);
    snprintf (msg, 75, "%ld", randNumber);
    Serial.print("Publish message: ");
    Serial.println(msg);
    client.publish("outTopicAndrea", msg);
// #########################################################
// 					FINE DA MODIFICARE
// #########################################################
  }
}

```


