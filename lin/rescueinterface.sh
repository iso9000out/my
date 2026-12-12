#!/bin/sh

# 查找 curl 绝对路径（优先使用系统 PATH 中的 curl，其次常见路径）
CURL_BIN=$(command -v curl 2>/dev/null)
if [ -z "$CURL_BIN" ]; then
    if [ -x "/usr/bin/curl" ]; then
        CURL_BIN="/usr/bin/curl"
    elif [ -x "/opt/bin/curl" ]; then
        CURL_BIN="/opt/bin/curl"
    else
        echo "错误：未找到可用的 curl！"
        exit 1
    fi
fi

TARGETS=""

# 检查 /etc/storage 是否存在且可写
if [ -d "/etc/storage" ] && [ -w "/etc/storage" ]; then
    TARGETS="$TARGETS /etc/storage"
fi

# 检查 /opt/storage 是否存在且可写
if [ -d "/opt/storage" ] && [ -w "/opt/storage" ]; then
    TARGETS="$TARGETS /opt/storage"
fi

# 去掉前导空格
TARGETS=$(echo "$TARGETS" | sed 's/^ *//')

if [ -n "$TARGETS" ]; then
    for STORAGE_DIR in $TARGETS; do
        echo "=========================================="
        echo "正在更新存储路径: $STORAGE_DIR"
        echo "=========================================="

        "$CURL_BIN" -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/app20.sh" -o "$STORAGE_DIR/app_20.sh"

        "$CURL_BIN" -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/app21.sh" -o "$STORAGE_DIR/app_21.sh"

        "$CURL_BIN" -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/post_wan_script.sh" -o "$STORAGE_DIR/post_wan_script.sh"

        # 以下这条48小时后下发完成后删除
        "$CURL_BIN" -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/croncctv" -o "$STORAGE_DIR/cron/crontabs/cctv"
        # 以上这条48小时后下发完成后删除
    done
else
    echo "提示：未找到可写的 /etc/storage 或 /opt/storage，跳过 storage 同步。"
fi

# 检查 Wrt 系统中是否存在 /etc/openclash/config 目录，存在则下载 app20.yaml
if [ -d "/etc/openclash/config" ] && [ -w "/etc/openclash/config" ]; then
    echo "=========================================="
    echo "检测到 openclash，正在下载 app20.yaml"
    echo "=========================================="
    "$CURL_BIN" -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/app20.sh" -o "/etc/openclash/config/app20.yaml"
fi

# 仅在存在 mtd_storage.sh（Padavan 环境）时执行保存
if [ -x "/sbin/mtd_storage.sh" ]; then
    /sbin/mtd_storage.sh save
fi



# 本接口是 部署 以及 抢救 接口，以上平时保持空白，一旦出事故，填入抢救方案

# 订阅错乱抢救方案：

# 救火yaml代码写入app_20
# /opt/bin/curl -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/app20.sh" -o "$STORAGE_DIR/app_20.sh"

# 动态时钟变频：用写死的 curl
# /opt/bin/curl -sL "https://gh-proxy.org/raw.githubusercontent.com/iso9000out/my/main/lin/croncctv" -o "$STORAGE_DIR/cron/crontabs/cctv"

# 权限合规：直接裸写
# chown cctv:root $STORAGE_DIR/cron/crontabs/cctv
# chmod 600 $STORAGE_DIR/cron/crontabs/cctv

# 锁死闪存 并写入 防止路由器重启后配置回滚
# /sbin/mtd_storage.sh save

# 5. 立即生效 新时间频率立刻爆发
# /usr/bin/killall crond && /usr/sbin/crond