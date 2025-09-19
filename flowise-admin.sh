#!/bin/bash
# Flowise Admin CLI
# Herramienta para administrar Flowise en servidores Linux

SERVICE_NAME="flowise"
DB_PATH="$HOME/.flowise/database.sqlite"
ENV_PATH="$HOME/Flowise/.env"
WORKDIR="$HOME/Flowise"

show_help() {
    echo "Flowise Admin CLI"
    echo "Uso: $0 [comando]"
    echo ""
    echo "Comandos disponibles:"
    echo "  status       Ver estado del servicio"
    echo "  start        Iniciar Flowise"
    echo "  stop         Detener Flowise"
    echo "  restart      Reiniciar Flowise"
    echo "  logs         Ver logs en tiempo real"
    echo "  logs-tail    Últimos 200 logs"
    echo "  port         Ver puerto en uso"
    echo "  files        Listar archivos clave"
    echo "  db           Abrir base de datos SQLite"
    echo "  env          Editar archivo .env"
    echo "  help         Mostrar esta ayuda"
}

case "$1" in
    status)
        systemctl status $SERVICE_NAME
        ;;
    start)
        sudo systemctl start $SERVICE_NAME
        ;;
    stop)
        sudo systemctl stop $SERVICE_NAME
        ;;
    restart)
        sudo systemctl restart $SERVICE_NAME
        ;;
    logs)
        sudo journalctl -u $SERVICE_NAME -f
        ;;
    logs-tail)
        sudo journalctl -u $SERVICE_NAME -n 200
        ;;
    port)
        grep PORT $ENV_PATH
        ;;
    files)
        echo "📂 Archivos principales:"
        echo " - Código fuente: $WORKDIR"
        echo " - Base de datos: $DB_PATH"
        echo " - Configuración: $ENV_PATH"
        echo " - Servicio systemd: /etc/systemd/system/${SERVICE_NAME}.service"
        ;;
    db)
        sqlite3 $DB_PATH
        ;;
    env)
        nano $ENV_PATH
        ;;
    help|*)
        show_help
        ;;
esac
