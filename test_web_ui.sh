#!/bin/bash
echo "================ GPTWOL汉化版本网页测试 ================="
echo "测试时间: $(date)"
echo ""

# 1. 基本连接测试
echo "1. 基本连接测试"
echo "----------------------------------------"
if curl -s -o /dev/null -w "HTTP状态码: %{http_code}\n" http://localhost:5001; then
    echo "✓ 网页服务正常"
else
    echo "✗ 网页服务异常"
fi

# 2. 中文内容检测
echo ""
echo "2. 中文内容检测"
echo "----------------------------------------"
HTML_CONTENT=$(curl -s http://localhost:5001)

declare -A chinese_terms
chinese_terms["添加设备"]="主界面添加按钮"
chinese_terms["设备名称"]="设备名称标签"
chinese_terms["MAC地址"]="MAC地址标签"
chinese_terms["IP地址"]="IP地址标签"
chinese_terms["状态检测"]="状态检测标签"
chinese_terms["扫描网络"]="扫描按钮"
chinese_terms["选择设备"]="扫描弹窗标题"
chinese_terms["正在扫描"]="扫描进度提示"
chinese_terms["保存"]="保存按钮"
chinese_terms["取消"]="取消按钮"
chinese_terms["删除"]="删除按钮"
chinese_terms["唤醒"]="唤醒按钮"
chinese_terms["睡眠"]="睡眠按钮"
chinese_terms["编辑设备"]="编辑对话框标题"
chinese_terms["确认删除"]="删除确认标题"
chinese_terms["按名称排序"]="排序选项"
chinese_terms["按IP排序"]="排序选项"
chinese_terms["按MAC排序"]="排序选项"
chinese_terms["搜索名称"]="搜索框提示"

found_count=0
for term in "${!chinese_terms[@]}"; do
    if echo "$HTML_CONTENT" | grep -q "$term"; then
        echo "✓ ${chinese_terms[$term]}: 已汉化"
        ((found_count++))
    else
        echo "○ ${chinese_terms[$term]}: 未找到"
    fi
done

echo ""
echo "汉化统计: $found_count/${#chinese_terms[@]} 个关键术语已检测"

# 3. 页面结构检查
echo ""
echo "3. 页面结构检查"
echo "----------------------------------------"
echo "HTML标签检查:"
grep -c "<html\|<head\|<body\|<div class=\"container\"" <<< "$HTML_CONTENT" | awk '{print "  找到 "$1" 个关键HTML标签"}'

# 4. 功能按钮检查
echo ""
echo "4. 功能按钮检查"
echo "----------------------------------------"
echo "关键按钮是否存在:"
if echo "$HTML_CONTENT" | grep -q "data-bs-target=\"#addComputer\""; then
    echo "✓ 添加设备按钮: 存在"
else
    echo "✗ 添加设备按钮: 缺失"
fi

if echo "$HTML_CONTENT" | grep -q "id=\"darkModeSwitch\""; then
    echo "✓ 深色模式开关: 存在"
else
    echo "✗ 深色模式开关: 缺失"
fi

# 5. JavaScript文件检查
echo ""
echo "5. JavaScript文件检查"
echo "----------------------------------------"
JS_FILES=("updatestatus.js" "arpscan.js" "delcomputer.js" "editcomputer.js" "editcron.js")
for js_file in "${JS_FILES[@]}"; do
    if [ -f "app/templates/js/$js_file" ]; then
        size=$(stat -c%s "app/templates/js/$js_file")
        echo "  $js_file: ${size}字节"
    else
        echo "  $js_file: 文件不存在"
    fi
done

echo ""
echo "================ 测试完成 ================="
echo "访问地址: http://localhost:5001"
echo "如需启用登录: docker run ... -e ENABLE_LOGIN=true ..."
echo ""
echo "建议:"
if [ $found_count -lt 15 ]; then
    echo "⚠ 汉化程度较低，建议继续汉化JavaScript文件"
else
    echo "✓ 汉化程度良好，基本可用"
fi
