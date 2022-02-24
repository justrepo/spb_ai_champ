#!/bin/bash
rm -f model.zip

7z a model.zip codegame/ debugging/ log/ model/ positionFinder/ productionPlan/ strategy/ strategyData/ tasks/ utils/ CMakeLists.txt main.cpp Runner.cpp Runner.h Stream.cpp Stream.hpp TcpStream.cpp TcpStream.hpp