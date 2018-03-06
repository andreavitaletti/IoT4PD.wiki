# Client Server and HTTP

In a Client Server architecture, the Client requests a service offered by the Server.

![](./assets/Internet_arch.jpg) 

In many cases, the client wants to get a resource (e.g. a Web Page) on the server. To access such resource, it has to specify the URL of that resource.


## Protocol

![](./assets/protocol.png) 



## HTTP Protocol

![](./assets/http.png) 

### HTTP Request

![](./assets/HTTPrequest.jpg) 

Main methods are
* GET
* POST
* PUT 
* DELETE

[GET vs. POST](https://www.w3schools.com/tags/ref_httpmethods.asp)

### HTTP Response

![](./assets/HTTPresponse.jpg) 

### Exercise

1. Open any URL (e.g. http://www.uniroma1.it) on chrome.
2. Click with the right button an choose inspect
3. Look the Network TAB

![](./assets/exercise1.png) 

# REST and CRUD

Good, now that you know how to access a resource over the Web is time to use this in order to **C**reate new resources or **R**ead, **U**pdate or **D**elete existing ones (i.e. CRUD). To this purpose, you can use the HTTP methods in accordance with the RESTful style. You have simply to associate to each HTTP method on a given resource a specific semantic as outlined below. 

![](./assets/crud.jpg) 

![](./assets/rest1.png) 
