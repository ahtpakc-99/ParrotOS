# 🦜 ParrotOS Pentest Environment

Repositório dedicado à configuração, customização e uso do sistema **ParrotOS** como ambiente principal de testes de intrusão (Pentest) e cibersegurança ofensiva.

> 📍 Ideal para profissionais e estudantes da área de segurança ofensiva que desejam montar um ambiente sólido, prático e portátil de pentest.

---

## 📦 Conteúdo do Repositório

Este repositório inclui:

- ✅ Scripts de instalação e pós-instalação no ParrotOS
- ⚙️ Customizações de terminal (ZSH, prompt, aliases e plugins)
- 🧰 Instalação de ferramentas adicionais
- 📁 Organização de diretórios para projetos, wordlists e logs
- 🧪 Exemplos de comandos e práticas reais de pentest
- 🧠 Anotações e dicas de uso do ambiente Parrot

---

## 🚀 Objetivo

Este projeto tem como foco:

1. Criar um ambiente **ParrotOS funcional e otimizado** para operações de Red Team.
2. Automatizar configurações básicas e avançadas do sistema.
3. Manter um histórico de práticas, testes e comandos importantes realizados em campo.
4. Servir como **base pública de conhecimento** sobre exploração, pós-exploração e boas práticas com o ParrotOS.

---

## 🧪 Requisitos

- ✅ Parrot OS (preferencialmente versão Security ou Home)
- ✅ Git
- ✅ Acesso root (ou sudo)

---

## 🛠️ Instalação e Setup

Clone o repositório:

```bash
git clone https://github.com/ahtpakc-99/ParrotOS.git
cd ParrotOS
Execute o script de setup:

bash
Copiar código
chmod +x setup-parrot.sh
./setup-parrot.sh
📂 Estrutura Recomendada
bash
Copiar código
ParrotOS/
├── setup-parrot.sh          # Script de configuração inicial
├── zsh/                     # Plugins, temas e configurações
├── tools/                   # Instalação de ferramentas manuais
├── notes/                   # Anotações de uso
├── reports/                 # Relatórios técnicos e templates
└── wordlists/               # Wordlists utilizadas nos testes
📌 Customizações Inclusas
Tema visual do terminal otimizado (ZSH com syntax highlighting e autosuggestions)

Atalhos para comandos comuns (ffuf, nmap, nc, etc.)

Organização de pastas para melhor fluxo operacional

Automações pós-instalação (Ex: instalação de NetExec, PEASS, LinEnum, etc.)

🤝 Contribuições
Contribuições são bem-vindas! Sinta-se livre para:

Sugerir melhorias

Adicionar novas ferramentas

Enviar seus próprios scripts e aliases

🧠 Créditos e Referências
Inspirado por práticas da comunidade de segurança ofensiva, documentação oficial do Parrot OS e laboratórios como:

TryHackMe

Hack The Box

Desec Security (DCPT)

🛡️ Licença
Este repositório está sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.

Mantenha seu ambiente afiado. Automatize, documente, explore. ⚔️
Leonardo Tito | Z Technologie