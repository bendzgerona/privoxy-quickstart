# Privoxy Quickstart Makefile
# Deploy config files to Termux privoxy directory

PRIVOXY_DIR = /data/data/com.termux/files/usr/etc/privoxy
LOG_DIR = /data/data/com.termux/files/usr/var/log/privoxy
TEMPLATES_DIR = $(PRIVOXY_DIR)/templates

FILES = config user.action user.filter match-all.action default.action default.filter trust

.PHONY: all deploy restart status clean backup

all: deploy restart

deploy:
	mkdir -p $(PRIVOXY_DIR) $(LOG_DIR) $(TEMPLATES_DIR)
	cp config $(PRIVOXY_DIR)/config
	cp user.action $(PRIVOXY_DIR)/user.action
	cp user.filter $(PRIVOXY_DIR)/user.filter
	cp match-all.action $(PRIVOXY_DIR)/match-all.action
	cp default.action $(PRIVOXY_DIR)/default.action
	cp default.filter $(PRIVOXY_DIR)/default.filter
	cp trust $(PRIVOXY_DIR)/trust
	@echo "Files deployed to $(PRIVOXY_DIR)"

restart:
	sv down privoxy 2>/dev/null || true
	sleep 1
	sv up privoxy
	@echo "Privoxy restarted"

status:
	sv status privoxy
	@tail -5 $(LOG_DIR)/logfile 2>/dev/null || echo "No log file"

backup:
	mkdir -p backup
	cp $(PRIVOXY_DIR)/config backup/config.bak
	cp $(PRIVOXY_DIR)/user.action backup/user.action.bak
	cp $(PRIVOXY_DIR)/user.filter backup/user.filter.bak
	@echo "Backup created in ./backup/"

clean:
	rm -rf backup
	@echo "Cleaned up"
