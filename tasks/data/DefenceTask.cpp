//
// Created by nikita on 11/30/21.
//
#include "DefenceTask.h"

DefenceTask::DefenceTask(model::FlyingWorkerGroup opponentFlyingGroup, uint32_t playerIndex)
    : opponentFlyingGroup(opponentFlyingGroup), playerIndex(playerIndex) {}