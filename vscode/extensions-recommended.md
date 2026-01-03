# Extensões Recomendadas para VS Code

## Essenciais

### Temas e Ícones
```bash
code --install-extension PKief.material-icon-theme
code --install-extension GitHub.github-vscode-theme
code --install-extension Catppuccin.catppuccin-vsc
code --install-extension dracula-theme.theme-dracula
```

### Produtividade Geral
```bash
code --install-extension vscodevim.vim                    # Vim keybindings
code --install-extension eamodio.gitlens                  # Git supercharged
code --install-extension usernamehw.errorlens             # Inline errors
code --install-extension aaron-bond.better-comments       # Comentários coloridos
code --install-extension naumovs.color-highlight          # Preview de cores
code --install-extension christian-kohler.path-intellisense  # Autocomplete de paths
code --install-extension formulahendry.auto-rename-tag    # Renomear tags HTML
code --install-extension streetsidesoftware.code-spell-checker  # Spell checker
```

### Git & GitHub
```bash
code --install-extension GitHub.vscode-pull-request-github  # PRs no VS Code
code --install-extension mhutchie.git-graph                 # Git graph
code --install-extension donjayamanne.githistory            # Git history
```

## Linguagens Específicas

### JavaScript/TypeScript/Node.js
```bash
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension ms-vscode.vscode-typescript-next
code --install-extension VisualStudioExptTeam.vscodeintellicode
code --install-extension bradlc.vscode-tailwindcss
```

### Python
```bash
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension ms-python.black-formatter
code --install-extension ms-python.isort
code --install-extension charliermarsh.ruff
```

### Web Development
```bash
code --install-extension ecmel.vscode-html-css
code --install-extension zignd.html-css-class-completion
code --install-extension ritwickdey.LiveServer
code --install-extension pranaygp.vscode-css-peek
```

### React/Vue/Angular
```bash
code --install-extension dsznajder.es7-react-js-snippets
code --install-extension Vue.volar
code --install-extension Angular.ng-template
```

### Docker & Kubernetes
```bash
code --install-extension ms-azuretools.vscode-docker
code --install-extension ms-kubernetes-tools.vscode-kubernetes-tools
```

### Database
```bash
code --install-extension mtxr.sqltools
code --install-extension mongodb.mongodb-vscode
```

### Markdown
```bash
code --install-extension yzhang.markdown-all-in-one
code --install-extension DavidAnson.vscode-markdownlint
```

### YAML/TOML/JSON
```bash
code --install-extension redhat.vscode-yaml
code --install-extension tamasfe.even-better-toml
```

### Rust
```bash
code --install-extension rust-lang.rust-analyzer
code --install-extension vadimcn.vscode-lldb
```

### Go
```bash
code --install-extension golang.go
```

### Remote Development
```bash
code --install-extension ms-vscode-remote.remote-ssh
code --install-extension ms-vscode-remote.remote-containers
code --install-extension ms-vscode.remote-explorer
```

## Instalar Todas as Essenciais

```bash
# Copie e cole no terminal para instalar todas as extensões essenciais
code --install-extension PKief.material-icon-theme && \
code --install-extension eamodio.gitlens && \
code --install-extension usernamehw.errorlens && \
code --install-extension aaron-bond.better-comments && \
code --install-extension christian-kohler.path-intellisense && \
code --install-extension formulahendry.auto-rename-tag && \
code --install-extension GitHub.vscode-pull-request-github && \
code --install-extension mhutchie.git-graph && \
code --install-extension dbaeumer.vscode-eslint && \
code --install-extension esbenp.prettier-vscode && \
code --install-extension ms-python.python && \
code --install-extension ms-python.vscode-pylance
```

## Verificar Extensões Instaladas

```bash
code --list-extensions
```
