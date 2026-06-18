SHELL := /bin/sh

ROOT := $(CURDIR)
LINK := $(ROOT)/scripts/link

.PHONY: install-core install-bin install-git install-zsh install-oh-my-zsh install-nvim install-agents install-openspec check

install-core: install-bin install-git install-zsh install-nvim install-agents install-openspec

install-bin:
	@mkdir -p "$(HOME)/.local/bin"
	@for file in "$(ROOT)"/bin/*; do \
		[ -f "$$file" ] || continue; \
		"$(LINK)" "$$file" "$(HOME)/.local/bin/$$(basename "$$file")"; \
	done

install-git:
	@"$(LINK)" "$(ROOT)/git/gitconfig" "$(HOME)/.gitconfig"
	@[ -e "$(HOME)/.gitconfig.local" ] || touch "$(HOME)/.gitconfig.local"
	@printf 'ok %s\n' "$(HOME)/.gitconfig.local"

install-zsh: install-oh-my-zsh
	@"$(LINK)" "$(ROOT)/zsh/zshrc" "$(HOME)/.zshrc"
	@"$(LINK)" "$(ROOT)/zsh/zprofile" "$(HOME)/.zprofile"

install-oh-my-zsh:
	@if [ ! -d "$(HOME)/.oh-my-zsh" ]; then \
		git clone https://github.com/ohmyzsh/ohmyzsh.git "$(HOME)/.oh-my-zsh"; \
	else \
		printf 'ok %s\n' "$(HOME)/.oh-my-zsh"; \
	fi
	@if [ ! -d "$(HOME)/.oh-my-zsh/custom/themes/powerlevel10k" ]; then \
		git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$(HOME)/.oh-my-zsh/custom/themes/powerlevel10k"; \
	else \
		printf 'ok %s\n' "$(HOME)/.oh-my-zsh/custom/themes/powerlevel10k"; \
	fi

install-nvim:
	@mkdir -p "$(HOME)/.config"
	@"$(LINK)" "$(ROOT)/nvim" "$(HOME)/.config/nvim"

install-agents:
	@mkdir -p "$(HOME)/.agents"
	@"$(LINK)" "$(ROOT)/agents/agents.toml" "$(HOME)/.agents/agents.toml"
	@if command -v pnpm >/dev/null 2>&1; then \
		pnpm dlx @sentry/dotagents --user install; \
	elif command -v npx >/dev/null 2>&1; then \
		npx --yes @sentry/dotagents --user install; \
	elif command -v bunx >/dev/null 2>&1; then \
		bunx @sentry/dotagents --user install; \
	else \
		printf 'skip dotagents install: pnpm, npx, or bunx is required\n'; \
	fi

install-openspec:
	@if command -v npm >/dev/null 2>&1; then \
		npm install -g @fission-ai/openspec@latest; \
	else \
		printf 'skip OpenSpec install: npm is required\n'; \
	fi

check:
	@sh -n "$(ROOT)/scripts/link"
	@bash -n "$(ROOT)/bin/git-delete-squashed"
	@git config --file "$(ROOT)/git/gitconfig" --list >/dev/null
	@if command -v zsh >/dev/null 2>&1; then zsh -n "$(ROOT)/zsh/zshrc"; fi
	@printf 'checks passed\n'
