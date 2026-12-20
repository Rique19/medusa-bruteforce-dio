# Matriz de Ataque, Detecção e Mitigação

| Cenário | Técnica / Risco | Indicador em Logs | Mitigação Recomendada |
| :--- | :--- | :--- | :--- |
| **FTP (porta 21)** | Força bruta clássica contra credenciais fracas | Rajadas de falha de autenticação no mesmo IP/usuário | Desativar FTP puro (usar SFTP/FTPS), aplicar *rate limiting* e Fail2Ban |
| **Web / DVWA (porta 80/443)** | Automação de login em formulários sem proteção | Picos de requisições `POST` seguidas de `401/403` ou erro de login | MFA, CAPTCHA, bloqueio progressivo, WAF e tokens anti-CSRF |
| **SMB (portas 139/445)** | *Password spraying* (1–2 senhas em vários usuários) | Eventos repetidos de falha de logon (`STATUS_LOGON_FAILURE`) em múltiplas contas | Política de senhas fortes, *lockout* com *backoff*, desativar SMBv1 e segmentar rede |