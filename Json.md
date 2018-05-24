# [JSON](https://www.w3schools.com/js/js_json_intro.asp): JavaScript Object Notation.

JSON is a syntax for storing and exchanging data.

A simple JSON object is 


`jsonobj = { "name":"John", "age":30, "car":null }`


this object has three keys: _name, age and car_ with corresponding values _John, 30 and null_.

To access the value of the key name you have simply to write

`jsonobj.name`

An object can also be an array 

`jsonobj = { "name":"John", "age":30, "cars":["Ferrari", "Lamborghini"] }`

to access the value of the array you have to write 

`jsonobj.cars[0]` will return Ferrari

A convenient way to deal with JSON in node-red is the json-db-node-red that can be installed using the *manage palette* menu.

IN the following example we show a simple flow to manage the incremental add of data into a JSON DB.

![](./assets/JSON1.png) 

1. Clear the JSON DB. It is sufficient to send a message with the structure of the JSON, in this case {"value":[]}. Note that the JSON DB options in the following picture. In particular the merge option is not selected. In such way the DB is initialized with {"value":[]} 
![](./assets/JSON2.png) 
2. To add an entry, we simply wire the function block generating the sequential entries to the DB. The content of the function is the following and the function is triggered each time we push the inject button.
```js
// initialise the counter to 0 if it doesn't exist already
var count = context.get('count')||0;
count += 1;
// store the value back
context.set('count',count);
// make it part of the outgoing msg object
msg.payload = {"value":[count]};
return msg;
```
Note that in this case the merge option is selected as shown below
![](./assets/JSON2.png)
3. Finally you can get the values in the database. msg.payload.value will contain the values in the form of an array [1,2,3,4,...], msg.payload.value[0] will return 1.