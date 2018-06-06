# The Projects

## 2017
In 2017 students participate to the De Longhi content [Simbiosi](http://progettosimbiosidelonghi.com/) to design the future coffe machine.

In order to pass the exam on IoT they have to:

1) Deliver a matrix features/products that shows for each coffe machine in the market what are the main features related to the IoT
![](./assets/coffe_mat.jpg)

2) Envision your new coffe machine, with possibly new features
3) Define two distinctive feature and place each coffe machine, including your design (see point 2)  into a landscape according to their support (Low, Medium, High) of the selected features.

![](./assets/coffe_land.jpg)

4) Make a short video (<1.5 min) presenting the IoT feature of your coffe machine.
5) Simulate the coffe machine in the IoT via [Node Red](Node_red.md)
6) For a single feature, not necessarily among the most distinctive ones, implement a PoC on [Node MCU](Arduino.md)

## 2018

In 2018 students are developing a project on temporary urban communities.

I think the following picture should clarify how IoT can help 

![](./assets/vision.jpg)

To effectively exploit the IoT you should answer the following questions:

1. What is the problem affecting the community?
2. What should I measure to understand/monitor the problem? 
3. What actions, as part of my solution, should I perform to create awareness in the community and possibly address the  problem?
4. What should I measure to asses whether the proposed solution changed the community and/or solved the problem?. In other words, what metrics and what values of such metrics allow me to consider my solution successfully?

### An example: the treasure hunt

Assume we have a temporary community that meets occasionally for a treasure hunt the city http://www.thecityhunt.com/cities-to-hunt/team-building-milan/

1. The members of the community are not visiting some places
2. I should monitor the presence of the members in a given place (e.g. GPS pr BLE)
3. To create awareness of the "relevance" of the "unexplored" places we could give hints. As an example, big arrows, the size of which is proportional to the relevance, will pop up in some places of the city *(my fantastic product... recall I'm not a product designer :-)* suggesting the directions towards the places to explore  
![](./assets/before01.png)
4. The same technology used in 2 can give you indication on the attendance of the places in view of the action performed in 3. As an example you can show an heat map before and after. See http://www1.heatmapper.ca/geocoordinate/
![](./assets/before.png)

BTW ... big arrows are available ;-)

[![https://www.lookourway.com/custom-giant-arrow-inflatable/](./assets/arrows.jpg)](https://www.lookourway.com/custom-giant-arrow-inflatable/)

## Deliverables and exam

1. One minute video on the role of the IoT in you project, namely answer to the above four questions
2. Node-red flows simulating your solution, i.e. the things, the server, any other service you will possibly exploit
3. One of the simulated thing in step 2 must be implemented on a real device of your choice. Note that the communication link must be simulated as well, it is not a smart-object, it is an IoT device!

During the exam I might ask clarification on the   tech components of your project and on any of the concept we see in the lectures.