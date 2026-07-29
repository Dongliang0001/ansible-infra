#!/bin/bash
# 初始化 Vault 加密
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "=== 初始化 Ansible Vault ==="

# 生成密码文件
if [ ! -f "$PROJECT_DIR/vault/password_file" ]; then
    echo "生成 Vault 密码文件..."
    openssl rand -base64 32 > "$PROJECT_DIR/vault/password_file"
    chmod 600 "$PROJECT_DIR/vault/password_file"
    echo "密码文件已创建: vault/password_file"
else
    echo "密码文件已存在，跳过生成"
fi

# 加密 vault 文件
for vault_file in $(find "$PROJECT_DIR/inventory" -name "vault.yml" -path "*/group_vars/all/vault.yml"); do
    echo "加密: $vault_file"
    ansible-vault encrypt "$vault_file" --vault-password-file "$PROJECT_DIR/vault/password_file"
done

echo "=== Vault 初始化完成 ==="
