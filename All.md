# From Virtual to Real devices

Unfortunatelly [Arduino UNO](https://www.arduino.cc/) is not equipped with WiFi. You have either to buy a suitable shield or you can use the [nodeMCU](http://www.nodemcu.com/index_en.html). Among the possible nodemcu version we will use the ESP8266 NodeMCU **Amica** V2 Modulo ESP-12E WiFi Development Board for example available [here](https://www.amazon.it/AZDelivery-NodeMCU-esp8266-esp-12e-gratuito/dp/B06Y1LZLLY/ref=sr_1_1_sspa?__mk_it_IT=%C3%85M%C3%85%C5%BD%C3%95%C3%91&keywords=nodemcu+amica&qid=1557819030&s=gateway&sr=8-1-spons&psc=1). Please note that the same module is available on many online sites, select the most convenient one. 

>The Development Kit based on ESP8266, integrates GPIO, PWM, IIC, 1-Wire and ADC all in one board. 

![](./assets/nodemcu_pins.png) 

[How to set-up NodeMCU on Arduino IDE ](https://www.instructables.com/id/Quick-Start-to-Nodemcu-ESP8266-on-Arduino-IDE/) 

## Recall Reference Application: how to turn t1 into a real device

![](./assets/AGET.png)
![](./assets/APOST.png)


```c
#include <ESP8266WiFi.h>
#include <WiFiClient.h>
#include <ESP8266WebServer.h>
#include <ESP8266mDNS.h>
#include <ArduinoJson.h>

// thanks to mDNS you can call http://esp8266.local/ from your local network instead of the IP

#ifndef STASSID
#define STASSID "********************"
#define STAPSK  "********************"
#endif

const char* ssid = STASSID;
const char* password = STAPSK;

ESP8266WebServer server(80);

const int AnalogIn  = A0;
int readingIn = 0;
int ledPin = 16; // GPIO16 D0 see 

void handleRoot() {
  server.send(200, "text/plain", "hello from esp8266!");
}

void handleGet() {
    readingIn = analogRead(AnalogIn);
    //readingIn = random(1024);
    Serial.println(readingIn);
    server.send(200, "text/plain", String(readingIn));
}

void handlePost() {
  // curl -X POST -H "Content-Type: application/json"  -d '{"value":"abc"}' http://192.168.43.115/post
  /* version 6 of Arudino Json */
  StaticJsonDocument<200> doc;
  deserializeJson(doc, server.arg("plain"));
  serializeJsonPretty(doc["value"], Serial);
  server.send(200, "text/plain", doc["value"]);

  if (doc["value"] == "ON"){
      digitalWrite(ledPin, HIGH);
  }
   if (doc["value"] == "OFF"){
      digitalWrite(ledPin, LOW);
  }
}

void handleNotFound() {
  String message = "File Not Found\n\n";
  message += "URI: ";
  message += server.uri();
  message += "\nMethod: ";
  message += (server.method() == HTTP_GET) ? "GET" : "POST";
  message += "\nArguments: ";
  message += server.args();
  message += "\n";
  for (uint8_t i = 0; i < server.args(); i++) {
    message += " " + server.argName(i) + ": " + server.arg(i) + "\n";
  }
  server.send(404, "text/plain", message);
}

void setup(void) {
  pinMode(ledPin, OUTPUT);
  digitalWrite(ledPin, LOW);
  Serial.begin(115200);
  WiFi.mode(WIFI_STA);
  WiFi.begin(ssid, password);
  Serial.println("");

  // Wait for connection
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("");
  Serial.print("Connected to ");
  Serial.println(ssid);
  Serial.print("IP address: ");
  Serial.println(WiFi.localIP());

  if (MDNS.begin("esp8266")) {
    Serial.println("MDNS responder started");
  }

  server.on("/", handleRoot);
  server.on("/post", HTTP_POST, handlePost);
  server.on("/get", HTTP_GET, handleGet);

  server.on("/inline", []() {
    server.send(200, "text/plain", "this works as well");
  });

  server.onNotFound(handleNotFound);

  server.begin();
  Serial.println("HTTP server started");
}

void loop(void) {
  server.handleClient();
  MDNS.update();
}
```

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

