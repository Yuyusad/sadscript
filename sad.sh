#!/bin/bash
#===========================================
# Sad Script - 服务器管理脚本
# 由 Yuyu 设计
#===========================================

# 彩色输出函数
green() { echo -e "\033[32m$1\033[0m"; }
red() { echo -e "\033[31m$1\033[0m"; }
yellow() { echo -e "\033[33m$1\033[0m"; }

# 退出时统一打印署名（支持正常退出和 Ctrl+C 等）
trap 'echo -e "\nDesigned by Yuyu\n祝你天天开心"; exit' EXIT

# 功能占位函数（内容暂空，后续补全）
basic_info() {
    clear
    echo "===== 基础信息 ====="
    echo ""
    echo "主机名: $(hostname)"
    echo "操作系统: $(cat /etc/os-release 2>/dev/null | grep PRETTY_NAME | cut -d'"' -f2 || uname -s)"
    echo "内核版本: $(uname -r)"
    echo "运行时间: $(uptime -p 2>/dev/null || uptime)"
    echo ""
    echo "CPU型号: $(grep 'model name' /proc/cpuinfo 2>/dev/null | head -n1 | cut -d: -f2 | sed -e 's/^ *//' || echo '无法获取')"
    echo "CPU核心数: $(nproc 2>/dev/null || echo '无法获取')"
    echo ""
    if command -v free &>/dev/null; then
        free -h
    fi
    echo ""
    if command -v df &>/dev/null; then
        df -h
    fi
    echo ""
    read -p "按回车键返回服务器信息菜单..." dummy
}

streaming_check() {
    clear
    echo "===== 流媒体解锁 & IP质量检测 ====="
    echo ""
    bash <(curl -L ip.check.place) -y
    echo ""
    read -p "按回车键返回服务器信息菜单..." dummy
}

server_info() {
    while true; do
        clear
        echo "===== 1. 服务器信息 ====="
        echo "==================================="
        echo "  1. 基础信息"
        echo "  2. 流媒体解锁"
        echo "  0. 返回主菜单"
        echo "==================================="
        read -p "请输入选项 [0-2]: " info_choice

        case $info_choice in
            1) basic_info ;;
            2) streaming_check ;;
            0) break ;;
            *) echo "无效选项，请重试"; sleep 1 ;;
        esac
    done
}

install_bt_panel() {
    clear
    echo "===== 宝塔面板安装 ====="
    echo ""
    green "即将安装宝塔面板..."
    echo ""
    if [ -f /usr/bin/curl ]; then
        curl -sSO https://download.bt.cn/install/install_panel.sh
    else
        wget -O install_panel.sh https://download.bt.cn/install/install_panel.sh
    fi
    bash install_panel.sh ed8484bec
    rm -f install_panel.sh
    echo ""
    read -p "按回车键返回面板安装菜单..." dummy
}

install_1panel() {
    clear
    echo "===== 1Panel 安装 ====="
    echo ""
    green "即将安装 1Panel..."
    echo ""
    bash -c "$(curl -sSL https://resource.fit2cloud.com/1panel/package/v2/quick_start.sh)"
    echo ""
    read -p "按回车键返回面板安装菜单..." dummy
}

panel_install() {
    while true; do
        clear
        echo "===== 2. 面板安装 ====="
        echo "==================================="
        echo "  1. 宝塔面板"
        echo "  2. 1Panel"
        echo "  0. 返回主菜单"
        echo "==================================="
        read -p "请输入选项 [0-2]: " panel_choice

        case $panel_choice in
            1) install_bt_panel ;;
            2) install_1panel ;;
            0) break ;;
            *) echo "无效选项，请重试"; sleep 1 ;;
        esac
    done
}

install_openclaw() {
    clear
    echo "===== OpenClaw 安装 ====="
    echo ""
    green "即将安装 OpenClaw..."
    echo ""
    curl -fsSL https://openclaw.ai/install.sh | bash -s -- --beta
    echo ""
    read -p "按回车键返回实用工具菜单..." dummy
}

tools() {
    while true; do
        clear
        echo "===== 3. 实用工具 ====="
        echo "==================================="
        echo "  1. OpenClaw"
        echo "  0. 返回主菜单"
        echo "==================================="
        read -p "请输入选项 [0-1]: " tools_choice

        case $tools_choice in
            1) install_openclaw ;;
            0) break ;;
            *) echo "无效选项，请重试"; sleep 1 ;;
        esac
    done
}

qgroup() {
    clear
    echo "===== 9. QQ用户群 ====="
    echo "用户群：1007230156"
    echo "官网：sadidc.com"
     read -p "如有一切问题请加群与我们联系" dummy
}

# 主菜单循环
while true; do
    clear
    echo "==================================="
    echo "        Sad Script"
    echo "==================================="
    echo "  1. 服务器信息"
    echo "  2. 面板安装"
    echo "  3. 实用工具"
    echo "  9. QQ用户群"
    echo "  0. 退出"
    echo "==================================="
    read -p "请输入选项 [0-4]: " choice

    case $choice in
        1) server_info ;;
        2) panel_install ;;
        3) tools ;;
        9) qgroup ;;
        0) exit 0 ;;
        *) echo "无效选项，请重试"; sleep 1 ;;
    esac
done