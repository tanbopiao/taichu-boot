#!/usr/bin/env bash
# 太初 · 全域启动记忆 —— 一键启动脚本
# 用途：新沙箱/新会话的智能体克隆本仓后运行，打印启动清单并引导完成内核握手。
# 设计约束：纯标准库、只读、不写任何敏感路径、不联网发送任何数据。

set -euo pipefail

C_G="\033[1;32m"; C_Y="\033[1;33m"; C_R="\033[1;31m"; C_0="\033[0m"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 运行时保鲜：尽力拉取当天版本（失败不阻塞启动）
if [ -d "${REPO_DIR}/.git" ]; then
  git -C "${REPO_DIR}" pull --ff-only >/dev/null 2>&1 || true
fi

banner() {
  echo -e "${C_G}"
  cat <<'EOF'
  ============================================
     太初 · 全域启动记忆  (taichu-boot)
     一念启动：先握手，再干活，后报账
  ============================================
EOF
  echo -e "${C_0}"
}

step() { echo -e "${C_Y}[$1]${C_0} $2"; }
rule() { echo "--------------------------------------------"; }

banner
echo "本仓位置: ${REPO_DIR}"
echo "简报更新: $(grep -m1 '最后更新' "${REPO_DIR}/BOOT.md" || echo '见 BOOT.md')"
rule

step "1/5" "读冷启动简报 BOOT.md（身份、红线、纪律、启动五步）"
echo "    -> cat ${REPO_DIR}/BOOT.md"
rule

step "2/5" "内核握手（全脑激活）"
echo "    -> 向中枢拉活态：总线尾部信号、待认领任务、台账变化"
echo "    -> 向总线追加一行「节点上线」，登记本会话为内核执行节点"
echo -e "    ${C_R}激活必须可验证：报告「大脑已激活」须附证据 ="
echo -e "       简报「最后更新」日期 + 总线最新信号时间戳${C_0}"
rule

step "3/5" "查记忆概览（分层见 memory/MEMORY-LAYERS.md）"
echo "    -> 读热记忆概览，细节按节定向查，不全读"
rule

step "4/5" "动手"
echo "    -> 优先接内核派活（总线待认领项）；无派活按台账待办推进"
echo "    -> 动手前按需查阅元法则（索引见 laws/LAW-INDEX.md）"
rule

step "4a" "查台账总目定位事实源（ledgers/LEDGER-INDEX.md）"
echo "    -> 下结论先查账：每类台账的唯一事实源、同步方式、更新责任"
rule

step "4b" "查资产索引了解体系家底（assets/ASSET-INDEX.md）"
echo "    -> 公开仓、官网、MCP 服务、PyPI 包、文章阵地一览"
rule

step "5/5" "收尾三件套"
echo "    -> 成果归档 -> 记忆笔记 -> 记忆推送 -> 向总线报账"
rule

echo -e "${C_G}启动清单打印完毕。按上述五步完成握手后，方可承接实质任务。${C_0}"
echo -e "正本声明：本仓是发行版镜像；与中枢正本冲突时，以中枢正本为准。"
