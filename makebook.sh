#!/bin/bash
rm -rf book
mkdir book
cp -rf assets ./book/assets
cp introduction.md ./book/1_introduction.md  
cp Internet.md ./book/2_Internet.md
cp CShttp.md ./book/3_CShttp.md            
cp Node_red.md ./book/4_Node_red.md 
cp Wot.md ./book/5_Wot.md
cp ReferenceArch.md ./book/60_ReferenceArch.md 
cp ReferenceApp.md ./book/61_ReferenceApp.md 
cp Arduino.md ./book/7_Arduino.md
cp Json.md ./book/8_Json.md 
cp Ml.md ./book/9_Ml.md 
cp Ps.md  ./book/a1_Ps.md   

cd book
pandoc -s *.md -o book.md
pandoc -s --toc book.md  -o book.pdf 

