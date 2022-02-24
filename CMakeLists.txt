cmake_minimum_required(VERSION 3.5)
project(spb_ai_champ)

set(CMAKE_CXX_STANDARD 17)

add_compile_options(-gdwarf-4)
if (NOT CMAKE_CXX_FLAGS STREQUAL "")
    string(REPLACE " " ";" CMAKE_CXX_FLAGS_LIST ${CMAKE_CXX_FLAGS})
endif ()
list(APPEND CMAKE_CXX_FLAGS_LIST -Wno-unknown-pragmas -Wno-trigraphs) # -Wno-unknown-pragmas to avoid warnings to pragma ide
list(JOIN CMAKE_CXX_FLAGS_LIST " " CMAKE_CXX_FLAGS)

if (NOT CMAKE_CXX_FLAGS_RELEASE STREQUAL "")
    string(REPLACE " " ";" CMAKE_CXX_FLAGS_RELEASE_LIST ${CMAKE_CXX_FLAGS_RELEASE})
endif ()
list(APPEND CMAKE_CXX_FLAGS_RELEASE_LIST -O3)
list(JOIN CMAKE_CXX_FLAGS_RELEASE_LIST " " CMAKE_CXX_FLAGS_RELEASE)

if (NOT CMAKE_CXX_FLAGS_DEBUG STREQUAL "")
    string(REPLACE " " ";" CMAKE_CXX_FLAGS_DEBUG_LIST ${CMAKE_CXX_FLAGS_DEBUG})
endif ()
list(APPEND CMAKE_CXX_FLAGS_DEBUG_LIST
        -Wall
        -Wextra
        -Wpedantic

        -Wcast-align
        -Wcast-qual
        -Wconversion
        -Wctor-dtor-privacy
        -Wduplicated-branches
        -Wduplicated-cond
        -Wextra-semi
        -Wfloat-equal
        -Wlogical-op
        -Wnon-virtual-dtor
        -Wold-style-cast
        -Woverloaded-virtual
        -Wredundant-decls
        -Wsign-conversion
        -Wsign-promo)
list(JOIN CMAKE_CXX_FLAGS_DEBUG_LIST " " CMAKE_CXX_FLAGS_DEBUG)

include_directories(.)

list(APPEND SOURCE_FILES
        codegame/ClientMessage.hpp codegame/ClientMessage.cpp
        codegame/ServerMessage.hpp codegame/ServerMessage.cpp
        )
list(APPEND SOURCE_FILES debugging/DebugCommand.hpp debugging/DebugCommand.cpp)
list(APPEND SOURCE_FILES
        model/Action.hpp model/Action.cpp
        model/Building.hpp model/Building.cpp
        model/BuildingAction.hpp model/BuildingAction.cpp
        model/BuildingProperties.hpp model/BuildingProperties.cpp
        model/BuildingType.hpp model/BuildingType.cpp
        model/DebugData.hpp model/DebugData.cpp
        model/FlyingWorkerGroup.hpp model/FlyingWorkerGroup.cpp
        model/Game.hpp model/Game.cpp
        model/MoveAction.hpp model/MoveAction.cpp
        model/Planet.hpp model/Planet.cpp
        model/Player.hpp model/Player.cpp
        model/Resource.hpp model/Resource.cpp
        model/Specialty.hpp model/Specialty.cpp
        model/WorkerGroup.hpp model/WorkerGroup.cpp
        )
list(APPEND SOURCE_FILES main.cpp)
list(APPEND SOURCE_FILES
        Runner.h Runner.cpp
        Stream.hpp Stream.cpp
        TcpStream.hpp TcpStream.cpp
        )
list(APPEND SOURCE_FILES
        strategyData/strategy/BuildingPlan.h strategyData/strategy/BuildingPlan.cpp
        productionPlan/LoadGraph.h productionPlan/LoadGraph.cpp
        productionPlan/maxLoad.h productionPlan/maxLoad.cpp
        )
list(APPEND SOURCE_FILES
        positionFinder/ClosePlanets.h positionFinder/ClosePlanets.cpp
        positionFinder/StartPosition.h positionFinder/StartPosition.cpp
        )
list(APPEND SOURCE_FILES
        log/Logger.h log/Logger.cpp
        log/Loggers.h log/Loggers.cpp
        log/LogLine.h log/LogLine.cpp
        )
list(APPEND SOURCE_FILES strategy/BaseStrategy.h strategy/BaseStrategy.cpp)
list(APPEND SOURCE_FILES
        strategy/AttackStrategy.h strategy/AttackStrategy.cpp
        strategy/BalancerTestStrategy.h strategy/BalancerTestStrategy.cpp
        strategy/FinalStrategy.h strategy/FinalStrategy.cpp
        strategy/FleeStrategy.h strategy/FleeStrategy.cpp
        strategy/PackageTestStrategy.h strategy/PackageTestStrategy.cpp
        strategy/RouteTestStrategy.h strategy/RouteTestStrategy.cpp
        )
list(APPEND SOURCE_FILES
        strategyData/game/Constants.h strategyData/game/Constants.cpp
        strategyData/game/Planets.h strategyData/game/Planets.cpp
        strategyData/game/PlanetGraph.h strategyData/game/PlanetGraph.cpp
        productionPlan/PlanObjects.h productionPlan/PlanObjects.cpp
        strategyData/game/Team.h strategyData/game/Team.cpp
        strategyData/strategy/Weights.h
        )
list(APPEND SOURCE_FILES
        strategyData/strategy/BuildActions.h strategyData/strategy/BuildActions.cpp
        strategyData/strategy/FlyingGroups.h strategyData/strategy/FlyingGroups.cpp
        strategyData/strategy/MoveActions.h strategyData/strategy/MoveActions.cpp
        strategyData/strategy/PlanetDanger.h strategyData/strategy/PlanetDanger.cpp
        productionPlan/ProductionPlans.h productionPlan/ProductionPlans.cpp
        strategyData/strategy/ResourcePlanner.h strategyData/strategy/ResourcePlanner.cpp
        )
list(APPEND SOURCE_FILES strategyData/StrategyData.h strategyData/StrategyData.cpp)
list(APPEND SOURCE_FILES
        tasks/data/AttackTask.h tasks/data/AttackTask.cpp
        tasks/data/BuildTask.h tasks/data/BuildTask.cpp
        tasks/data/DefenceTask.h tasks/data/DefenceTask.cpp
        tasks/data/LogisticsTask.h tasks/data/LogisticsTask.cpp
        tasks/data/RouteTask.h tasks/data/RouteTask.cpp
        )
list(APPEND SOURCE_FILES
        tasks/managers/Attack.h tasks/managers/Attack.cpp
        tasks/managers/Builds.h tasks/managers/Builds.cpp
        tasks/managers/Defence.h tasks/managers/Defence.cpp
        tasks/managers/Logistics.h tasks/managers/Logistics.cpp
        tasks/managers/Routes.h tasks/managers/Routes.cpp
        )
list(APPEND SOURCE_FILES
        tasks/Task.h
        tasks/TaskManager.h tasks/TaskManager.cpp
        tasks/Tasks.h tasks/Tasks.cpp
        )
list(APPEND SOURCE_FILES utils/vectorHelper.h)

add_executable(${PROJECT_NAME} ${SOURCE_FILES})

find_package(Threads REQUIRED)
if (Threads_FOUND)
    target_link_libraries(${PROJECT_NAME} Threads::Threads)
else ()
    message(FATAL_ERROR "Could not find Threads")
endif ()
