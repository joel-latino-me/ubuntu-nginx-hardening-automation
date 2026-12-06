# 🛡️ Ubuntu Server Hardening & NGINX Automation

**`Linux` • `Ubuntu Server` • `NGINX` • `UFW Firewall` • `Bash Scripting` • `Cron`**

Projeto prático de administração de sistemas Linux focado no provisionamento de um servidor web **NGINX**, aplicação de políticas restritivas de firewall (**UFW**), gestão granular de permissões e automação de rotinas de **Backup e Retenção de Logs**.

---

## 🏗️ Arquitetura e Fluxo do Sistema

```text
[Utilizador / Browser] 
       │ (HTTP - Porta 80)
       ▼
[Firewall UFW (Default Deny)] ──► Bloqueia portas não autorizadas
       │
       ▼
[Servidor Web NGINX] ─────────► Serve /var/www/myproject (Permissões 755)
       │
       ▼ (Logs de Acesso/Erro)
[/var/log/nginx] ──────────────► [Cron Job (02:00 AM)] ──► [backup_logs.sh] ──► [/var/backups/nginx_logs/*.tar.gz]
```

---

## 🚀 Etapas Implementadas

### 1. Provisionamento e Segurança de Rede (Hardening)
* Atualização completa de pacotes e kernel do **Ubuntu Server**.
* Configuração de firewall **UFW** com política *Zero-Trust* básica (`default deny incoming` / `default allow outgoing`).
* Liberação estrita apenas para administração remota (`OpenSSH` - Porta 22) e tráfego web (`Nginx HTTP` - Porta 80).

### 2. Gestão de Diretórios e Privilégios (Least Privilege)
* Criação da estrutura isolada em `/var/www/myproject`.
* Atribuição de propriedade ao utilizador de serviço (`webadmin:webadmin`) e aplicação de permissões `755` (`drwxr-xr-x`), garantindo que o NGINX apenas lê os ficheiros sem permissão de escrita.

### 3. Automação de Backups e Retenção (Bash + Cron)
* Desenvolvimento do script [`scripts/backup_logs.sh`](./scripts/backup_logs.sh) para compressão diária (`tar.gz`) dos logs do servidor com carimbo temporal (`YYYY-MM-DD_HH-MM`).
* **Política de Retenção:** Limpeza automática de backups com mais de 7 dias (`find -mtime +7 -delete`) para evitar esgotamento de disco (*Disk Full*).
* **Agendamento:** Execução autónoma via `crontab` do `root` todos os dias às `02:00 AM` com registo de auditoria em `/var/log/backup_script.log`.

---

## 📸 Evidências de Execução

* **Servidor Web NGINX Ativo:** Página padrão acessível via HTTP (Porta 80).

 <img width="886" height="323" alt="image" src="https://github.com/user-attachments/assets/a3c55f52-4eb2-4333-9dfe-a828836d63e8" />
  
* **Hardening de Firewall (UFW)**

  <img width="750" height="251" alt="image" src="https://github.com/user-attachments/assets/f1ff678e-32fe-480f-bdf8-5096181df963" />


* **Gestão de Permissões (755)**

<img width="694" height="40" alt="image" src="https://github.com/user-attachments/assets/132a34f7-16f4-4a9f-8833-e39f7cd6df09" />



* **Backup Automatizado:** Ficheiro `.tar.gz` gerado com sucesso em `/var/backups/nginx_logs/`.

<img width="744" height="76" alt="image" src="https://github.com/user-attachments/assets/83f4890b-d137-4456-89cd-8de1620d217a" />


*  **Validação de Superfície de Ataque e Conectividade:**
* Execução de testes de varrimento TCP (`netcat`) para validar a eficácia das regras da firewall **UFW** e garantir o princípio da exposição mínima:
  * **Portas Autorizadas (`22/SSH` e `80/HTTP`):** Ativas e a aceitar ligações (`succeeded`).
  * **Portas Não Utilizadas (`21/FTP` e `3306/MySQL`):** Bloqueadas/recusadas, confirmando ausência de serviços desnecessários expostos.

<img width="886" height="87" alt="image" src="https://github.com/user-attachments/assets/d031227a-66e7-479b-8c9d-d3fd9c4f39b6" />


---

## 🛠️ Competências Técnicas Demonstradas
`Linux Administration` • `Ubuntu Server` • `NGINX` • `Network Security (UFW)` • `Bash Scripting` • `Task Automation (Cron)` • `File Permissions`

