# Backup Automatizado com Bash

Script desenvolvido em Bash para realizar backups automatizados do diretório `/var/www/html` utilizado pelo Nginx.

O projeto utiliza o `tar` para compactar os arquivos e o `Cron` para agendar a execução automática do backup.

## Objetivo

Projeto desenvolvido para praticar conceitos de Linux, Bash, automação de tarefas, Cron, backups e gerenciamento de logs.

Projeto faz parte dos meus estudos em DevOps.

## Tecnologias

- Linux
- Bash
- Cron
- Tar

## Como funciona

O script:

1. Obtém a data e hora atual.
2. Cria automaticamente as pastas de backup e logs.
3. Realiza o backup do diretório `/var/www/html`.
4. Compacta os arquivos utilizando `tar`.
5. Salva o backup com a data e hora no nome do arquivo.
6. Registra as informações da execução em um arquivo de log.

## Configuração do Cron

1. Instalar:

```bash
sudo apt install cron -y
```

2. Configurar:

```bash
crontab -e
```

Adicionar:

```cron
0 12 * * 0 /bin/bash /caminho/para/backup.sh >> $HOME/logs/backup.log 2>&1
```

O backup vai ser realizado ao meio-dia do domingo.

## Backup e Logs

Os backups são armazenados em:

```bash
$HOME/backups
```

Os logs são armazenados em:

```bash
$HOME/logs
```