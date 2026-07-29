PLAYBOOK_DIR = playbooks
INVENTORY    = inventory/production

.PHONY: check deploy apply bootstrap users security list ping vault-edit help

check:                          ## 检查语法
	ansible-playbook $(PLAYBOOK_DIR)/site.yml -i $(INVENTORY) --syntax-check

deploy:                         ## Dry-run（不实际执行）
	ansible-playbook $(PLAYBOOK_DIR)/site.yml -i $(INVENTORY) --check --diff

apply:                          ## 真正执行部署
	ansible-playbook $(PLAYBOOK_DIR)/site.yml -i $(INVENTORY)

bootstrap:                      ## 新机器初始化
	ansible-playbook $(PLAYBOOK_DIR)/bootstrap.yml -i $(INVENTORY)

users:                          ## 仅用户管理
	ansible-playbook $(PLAYBOOK_DIR)/users.yml -i $(INVENTORY)

security:                       ## 安全加固
	ansible-playbook $(PLAYBOOK_DIR)/security.yml -i $(INVENTORY)

list:                           ## 列出所有主机
	ansible all -i $(INVENTORY) --list-hosts

ping:                           ## 测试连通性
	ansible all -i $(INVENTORY) -m ping

vault-edit:                     ## 编辑加密变量
	ansible-vault edit $(INVENTORY)/group_vars/all/vault.yml

help:                           ## 显示帮助
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'
