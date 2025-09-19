# 🚀 Flowise Admin CLI

Herramienta en **bash** para administrar [Flowise](https://github.com/FlowiseAI/Flowise) en servidores Linux.  
Incluye comandos para manejar el servicio, ver logs, acceder a la base de datos SQLite y revisar configuraciones clave.  

Además, se proporciona un ejemplo de archivo `systemd` para correr Flowise como servicio en segundo plano.

## 📂 Instalación

```bash
git clone https://github.com/tuusuario/flowise-admin.git
cd flowise-admin
chmod +x flowise-admin.sh
```

(Opcional: instalar globalmente)

```bash
sudo mv flowise-admin.sh /usr/local/bin/flowise-admin
```

## ⚙️ Configuración del servicio systemd

```bash
sudo cp flowise.service.example /etc/systemd/system/flowise.service
sudo systemctl daemon-reload
sudo systemctl enable flowise
sudo systemctl start flowise
sudo systemctl status flowise
```

## 📌 Uso de la CLI

```bash
./flowise-admin.sh [comando]
```

o si está instalada globalmente:

```bash
flowise-admin [comando]
```

## 📌 Comandos disponibles

- `status` → Ver estado del servicio
- `start` → Iniciar Flowise
- `stop` → Detener Flowise
- `restart` → Reiniciar Flowise
- `logs` → Ver logs en tiempo real
- `logs-tail` → Últimos 200 logs
- `port` → Ver puerto en uso
- `files` → Listar archivos clave
- `db` → Abrir base de datos SQLite
- `env` → Editar archivo `.env`
- `help` → Mostrar ayuda

## 📂 Archivos importantes

- Código fuente → `/home/usuario/Flowise`
- Base de datos → `/home/usuario/.flowise/database.sqlite`
- Configuración → `/home/usuario/Flowise/.env`
- Servicio systemd → `/etc/systemd/system/flowise.service`
