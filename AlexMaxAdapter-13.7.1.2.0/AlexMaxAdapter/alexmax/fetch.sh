#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "====>>> 开始拉取与解析 SPM 依赖..."
rm -rf .build
swift package resolve

echo "====>>> SPM 依赖拉取完毕！"
echo "SPM artifacts 产物列表:"
find .build/artifacts -name "*.xcframework" 2>/dev/null || true
