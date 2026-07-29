# Ansible Infrastructure Management

A standardized Ansible infrastructure management environment supporting CentOS/RHEL + Ubuntu/Debian hybrid environments, suitable for mid-scale scenarios (10-100 servers) with multi-person collaboration.

## Quick Start

### 1. Prerequisites

```bash
# CentOS/RHEL
sudo yum install -y ansible

# Ubuntu/Debian
sudo apt install -y ansible

# Or install via pip
pip install ansible
```

### 2. Configure Inventory

Edit `inventory/production/hosts.yml` with your actual server IPs:

```yaml
all:
  children:
    webservers:
      hosts:
        web-01:
          ansible_host: YOUR_SERVER_IP
  vars:
    ansible_user: deploy
```

### 3. Configure Variables

Edit `inventory/production/group_vars/all.yml` to adjust global parameters.

For sensitive variables, use Ansible Vault:

```bash
# Edit encrypted variables
ansible-vault edit inventory/production/group_vars/all/vault.yml
```

### 4. Test Connectivity

```bash
make ping
```

### 5. Deploy

```bash
# Syntax check
make check

# Dry-run (no actual changes)
make deploy

# Execute deployment
make apply
```

## Common Commands

| Command | Description |
|---------|-------------|
| `make help` | Show all available commands |
| `make ping` | Test connectivity to all hosts |
| `make check` | Playbook syntax check |
| `make deploy` | Dry-run deployment |
| `make apply` | Execute deployment |
| `make bootstrap` | Initialize new servers |
| `make users` | User management only |
| `make security` | Security hardening |
| `make list` | List all hosts |
| `make vault-edit` | Edit encrypted variables |

## Project Structure

```
ansible-infra/
├── ansible.cfg              # Ansible configuration
├── Makefile                 # Quick commands
├── inventory/               # Host inventory
│   ├── production/          # Production environment
│   └── staging/             # Staging environment
├── roles/                   # Ansible Roles
│   ├── common/              # Base configuration
│   ├── ntp/                 # Time synchronization
│   ├── ssh_hardened/        # SSH hardening
│   ├── users/               # User management
│   └── firewall/            # Firewall (firewalld/ufw)
├── playbooks/               # Playbooks
├── vault/                   # Vault passwords
└── scripts/                 # Helper scripts
```

## Roles Description

### common
- Set hostname
- Configure `/etc/hosts`
- Install base packages (vim, curl, wget, htop, etc.)
- Configure DNS (`/etc/resolv.conf`)
- Optimize kernel parameters (sysctl)
- Disable SELinux (optional, controlled by variable)

### ntp
- Install and configure chrony
- NTP time synchronization
- Support both CentOS and Ubuntu

### ssh_hardened
- Disable root password login
- Disable password authentication (key-only)
- Configure fail2ban
- Limit allowed users

### users
- Batch create users
- SSH public key distribution
- Sudo configuration (passwordless/password-required)

### firewall
- **CentOS/RHEL**: firewalld
- **Ubuntu**: ufw
- Configurable port whitelist via variables

## Vault Management

Sensitive variables are encrypted using Ansible Vault:

```bash
# Initialize vault (first time)
./scripts/init-vault.sh

# Edit encrypted variables
ansible-vault edit inventory/production/group_vars/all/vault.yml

# All vault variables should use 'vault_' prefix
# e.g., vault_db_password, vault_api_token
```

## Environment Isolation

The project supports multi-environment deployment:

```
inventory/
├── production/    # Production
│   ├── hosts.yml
│   └── group_vars/
└── staging/       # Staging
    ├── hosts.yml
    └── group_vars/
```

Switch environment by modifying `INVENTORY` in Makefile:

```makefile
INVENTORY = inventory/staging
```

## Notes

1. **Before first use**: Run `./scripts/init-vault.sh` to initialize Vault
2. **After changing passwords**: Update `vault/password_file` and re-encrypt vault.yml
3. **Adding hosts**: Edit `hosts.yml` then run `make ping` to test
4. **Security**: Never commit `vault/password_file` to Git

## License

MIT
