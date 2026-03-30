#!/bin/bash

# 编译脚本，用于在Linux系统上编译sylar核心框架（不包含数据库功能）

echo "开始编译sylar核心框架..."

# 创建build目录
if [ ! -d "build" ]; then
    mkdir build
fi

cd build

# 运行CMake配置
echo "运行CMake配置..."
cmake ..

# 编译项目
echo "编译项目..."
make -j4

# 检查编译结果
if [ $? -eq 0 ]; then
    echo "编译成功！"
else
    echo "编译失败！"
    exit 1
fi

cd ..
echo "编译完成。"
