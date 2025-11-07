#!/bin/bash

############################################
# 打开 ssh 服务
service ssh start
echo "export DISPLAY=:0" >> /root/.bashrc

############################################
# 将/usr/local/lib加入默认路径
echo "/usr/local/lib" | sudo tee /etc/ld.so.conf.d/local-lib.conf
echo "ldconfig" >> /root/.bashrc

############################################
# 设置 WORKSPACE
echo "export WORKSPACE=/root/code/go2_ws" >> /root/.bashrc
echo "set WORKSPACE:$WORKSPACE"
source /root/.bashrc

############################################
# 设置 安装 gdb eigen printer
cp $WORKSPACE/scripts/.gdbinit /root
cp $WORKSPACE/scripts/.gdb_eigen /root

cd $WORKSPACE

exec bash
