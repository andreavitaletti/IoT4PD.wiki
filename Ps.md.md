# Beyond Client Sever: the Publish Subscribe (P/S) paradigm

[Publish-subscribe](https://en.wikipedia.org/wiki/Publish%E2%80%93subscribe_pattern) is a messaging pattern where senders of messages, called publishers, do not program the messages to be sent directly to specific receivers, called subscribers, but instead characterize published messages into classes without knowledge of which subscribers, if any, there may be. Similarly, subscribers express interest in one or more classes and only receive messages that are of interest, without knowledge of which publishers, if any, there are.

Notice that this implies that communications are asynchronous. While in client-server mechanism the clients starts the request and waits for the answer from the server. In publish-subscribe, once the publisher publishes a content, it can proceed with other activities. Similarly the subscriber is notified when a new content it has subscribed to is available without having to wait for this event. 

We will only consider **topic-based** P/S systems. In this context, the publisher, publishes a couple **(topic,message)** as an example **(temperature,32 degree)**. All the subscribers to the topic temperature will be eventually notified when a new message of that topic is published (i.e. they will receive the message _32 degree_)

For the sake of simplicity, we will use [dweet.io](https://dweet.io/). 

> If your product, device, machine, gadget or thing can connect to the Internet, it can use dweet.io to easily publish and subscribe to data.

![](./assets/ps.png)

In this example, the topic is identified by the thing name _siamoinclasse_ and the message.payload (i.e. a timestamp) is published. The dweet.io input node is notified and write the message on the debug. 