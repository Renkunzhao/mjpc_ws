#!/bin/bash

# 获取项目根目录
PROJECT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"/../
mkdir -p $PROJECT_DIR/lib
mkdir -p $PROJECT_DIR/src

# Install Mujoco MPC
cd $PROJECT_DIR/src
git clone https://github.com/google-deepmind/mujoco_mpc
cd mujoco_mpc
mkdir build 
cd build
cmake .. -DCMAKE_BUILD_TYPE:STRING=Release -G Ninja -DCMAKE_C_COMPILER:STRING=clang-12 -DCMAKE_CXX_COMPILER:STRING=clang++-12 -DMJPC_BUILD_GRPC_SERVICE:BOOL=ON
cmake --build . --config=Release

cd $PROJECT_DIR
jq -s 'add' $(find . -name compile_commands.json) > build/compile_commands.json