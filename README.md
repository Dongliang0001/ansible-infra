# Ansible 基础设施管理

## 快速开始

### 1. 环境准备

```bash
# CentOS/RHEL
sudo yum install -y ansible

# Ubuntu/Debian
sudo apt install -y ansible

# 或通过 pip 安装
pip install ansible
```

### 2. 配置 Inventory

编辑 `inventory/production/hosts.yml`，填入实际服务器 IP：

```yaml
all:
  children:
    webservers:
      hosts:
        web-01:
          ansible_host: 你的服务器IP
  vars:
    ansible_user: deploy
```

### 3. 配置变量

编辑 `inventory/production/group_vars/all.yml`，调整全局参数。

敏感变量使用 Vault 加密：

```bash
# 编辑加密变量
ansible-vault edit inventory/production/group_vars/all/vault.yml
```

### 4. 测试连通性

```bash
make ping
```

### 5. 执行部署

```bash
# 语法检查
make check

# Dry-run
make deploy

# 真正执行
make apply
```

## 常用命令

| 命令 | 说明 |
|------|------|
| `make help` | 显示所有可用命令 |
| `make ping` | 测试所有主机连通性 |
| `make check` | Playbook 语法检查 |
| `make deploy` | Dry-run 部署 |
| `make apply` | 执行部署 |
| `make bootstrap` | 新机器初始化 |
| `make users` | 仅用户管理 |
| `make security` | 安全加固 |
| `make list` | 列出所有主机 |
| `make vault-edit` | 编辑加密变量 |

## 目录结构

```
ansible-infra/
├── ansible.cfg              # Ansible 配置
├── Makefile                 # 快捷命令
├── inventory/               # 主机清单
│   ├── production/          # 生产环境
│   └── staging/             # 预发布环境
├── roles/                   # Ansible Roles
│   ├── common/              # 基础配置
│   ├── ntp/                 # 时间同步
│   ├── ssh_hardened/        # SSH 加固
│   ├── users/               # 用户管理
│   └── firewall/            # 防火墙
├── playbooks/               # Playbooks
├── vault/                   # Vault 密码
└── scripts/                 # 辅助脚本
```

## 注意事项

1. **首次使用前**：运行 `scripts/init-vault.sh` 初始化 Vault
2. **修改密码后**：更新 `vault/password_file` 并重新加密 vault.yml
3. **新增主机**：编辑 `hosts.yml` 后运行 `make ping` 测试
4. **安全建议**：`vault/password_file` 不要提交到 Git
