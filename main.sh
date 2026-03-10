#!/bin/bash

# 全局变量
VERSION="1.0.0"
AUTHOR="你的名字"
REPO="my-toolbox"

# 颜色定义
RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
BLUE='\033[34m'
NC='\033[0m' # 重置颜色

# 获取系统语言
get_language() {
    local lang=$(locale | grep LANG | cut -d= -f2 | cut -d_ -f1)
    if [ "$lang" == "zh" ]; then
        echo "zh"
    else
        echo "en"
    fi
}

# 基础显示信息
show_banner() {
    echo -e "${BLUE}=======================================${NC}"
    echo -e "${GREEN}      My Toolbox - 版本 $VERSION       ${NC}"
    echo -e "${BLUE}=======================================${NC}"
}

# 菜单逻辑
main_menu() {
    local lang=$(get_language)
    
    if [ "$lang" == "zh" ]; then
        echo "1) 系统维护"
        echo "2) 安装 Docker"
        echo "3) 网络加速"
        echo "0) 退出"
        read -p "请选择: " choice
    else
        echo "1) System Maintenance"
        echo "2) Install Docker"
        echo "3) Network Acceleration"
        echo "0) Exit"
        read -p "Select choice: " choice
    fi

    case $choice in
        1) echo "执行系统维护...";;
        2) echo "执行 Docker 安装...";;
        3) echo "执行网络加速...";;
        0) exit 0;;
        *) echo "无效选项"; main_menu;;
    esac
}

# 主程序入口
clear
show_banner
main_menu
