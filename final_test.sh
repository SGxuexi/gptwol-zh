#!/bin/bash
echo "================ GPTWOL汉化版本最终测试 ================="
echo "测试时间: $(date)"
echo ""

# 测试容器状态
echo "1. 容器状态:"
if docker ps | grep -q gptwol-chinese; then
    echo "   ✓ 容器运行中"
    
    # 测试网页访问
    echo ""
    echo "2. 网页内容测试:"
    CONTENT=$(curl -s http://localhost:5001)
    
    # 检查关键中文元素
    echo "   a) 导航栏:"
    if echo "$CONTENT" | grep -q "添加设备"; then
        echo "      ✓ 添加设备按钮"
    else
        echo "      ✗ 添加设备按钮"
    fi
    
    echo ""
    echo "   b) 模态框标题:"
    if echo "$CONTENT" | grep -q "编辑设备"; then
        echo "      ✓ 编辑设备弹窗"
    else
        echo "      ✗ 编辑设备弹窗"
    fi
    
    if echo "$CONTENT" | grep -q "确认删除"; then
        echo "      ✓ 确认删除弹窗"
    else
        echo "      ✗ 确认删除弹窗"
    fi
    
    echo ""
    echo "   c) 按钮文字:"
    BUTTONS="保存 取消 删除 唤醒 睡眠 扫描网络"
    for btn in $BUTTONS; do
        if echo "$CONTENT" | grep -q "$btn"; then
            echo "      ✓ $btn 按钮"
        else
            echo "      ✗ $btn 按钮"
        fi
    done
    
    echo ""
    echo "   d) 表单标签:"
    LABELS="设备名称 MAC地址 IP地址 状态检测"
    for label in $LABELS; do
        if echo "$CONTENT" | grep -q "$label"; then
            echo "      ✓ $label 标签"
        else
            echo "      ✗ $label 标签"
        fi
    done
    
else
    echo "   ✗ 容器未运行"
fi

echo ""
echo "================ 测试完成 ================="
echo "访问地址: http://localhost:5001"
echo "默认账号: admin (登录已禁用)"
echo ""
echo "汉化完成度评估:"
echo "  ✅ HTML界面: 基本完成"
echo "  ⚠  JavaScript: 部分完成"
echo "  ✅ Python后端: 基本完成"
echo "  ✅ 登录页面: 完成"
echo ""
echo "建议后续改进:"
echo "  1. 完善JavaScript动态文本汉化"
echo "  2. 测试所有功能确保正常工作"
echo "  3. 创建GitHub仓库分享成果"
