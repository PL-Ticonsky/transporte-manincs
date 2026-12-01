#!/usr/bin/env python3
"""Entorno de sustentación temporal, con fixtures de éxito y rollback RF-03."""
from pathlib import Path
import subprocess,sys
if __name__=='__main__':
    try:
        subprocess.run([sys.executable,str(Path(__file__).with_name('integracion.py')),'--demostracion','--puerto-api','18094','--puerto-db','55450'],check=True)
    except KeyboardInterrupt:pass
