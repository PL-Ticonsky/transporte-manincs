#!/usr/bin/env python3
"""Instala el arranque de usuario del aplicativo local conectado a transporte.
No instala PostgreSQL ni cambia sus contraseñas. Requiere Linux/systemd de usuario.
"""
from pathlib import Path
import subprocess,sys
api=Path(__file__).resolve().parent
unit=f'''[Unit]
Description=Transporte Manints - API local con PostgreSQL transporte
After=network.target

[Service]
Type=simple
WorkingDirectory={api}
ExecStart={sys.executable} "{api}/ejecutar.py"
Environment=TRANSPORTE_DB_URL=jdbc:postgresql://127.0.0.1:5432/transporte?currentSchema=public&connectTimeout=5&socketTimeout=30
Environment=PORT=8080
Environment=TRANSPORTE_BIND=127.0.0.1
Restart=on-failure
RestartSec=5
TimeoutStopSec=30
UMask=0077

[Install]
WantedBy=default.target
'''
folder=Path.home()/'.config/systemd/user';folder.mkdir(parents=True,exist_ok=True)
path=folder/'transporte-manints.service'
if path.exists() and path.read_text()!=unit:
    raise SystemExit('Ya existe una unidad distinta: '+str(path)+'. Revísala antes de reemplazarla.')
path.write_text(unit)
subprocess.run(['systemctl','--user','daemon-reload'],check=True)
subprocess.run(['systemctl','--user','enable','--now','transporte-manints.service'],check=True)
print('Servicio instalado. URL: http://127.0.0.1:8080/ — base transporte, puerto PostgreSQL 5432.')
