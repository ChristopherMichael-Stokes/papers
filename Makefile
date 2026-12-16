.PHONY: setup check update-hooks

setup:
	uvx prek install

check:
	uvx prek run --all-files

update-hooks:
	uvx prek update --cooldown-days 7
