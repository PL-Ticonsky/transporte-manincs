#!/usr/bin/env python3
"""Compila y ejecuta localmente la API sin guardar credenciales de PostgreSQL.
Usa las dependencias del POM preparadas en ~/.m2 (mvn dependency:go-offline).
"""
from pathlib import Path
import argparse,os,shutil,subprocess,sys

def main():
    args=argparse.ArgumentParser(description=__doc__)
    args.add_argument('--puerto',type=int,default=int(os.environ.get('PORT','8080')))
    args.add_argument('--url',default=os.environ.get('TRANSPORTE_DB_URL','jdbc:postgresql://127.0.0.1:5432/transporte?currentSchema=public&connectTimeout=5&socketTimeout=30'))
    options=args.parse_args();api=Path(__file__).resolve().parent
    if not 1<=options.puerto<=65535:args.error('Puerto inválido')
    if not options.url.startswith('jdbc:postgresql://'):args.error('Se requiere una URL JDBC PostgreSQL')
    if not shutil.which('java') or not shutil.which('javac'):raise SystemExit('Instala un JDK 17 o posterior.')
    m2=Path.home()/'.m2/repository'
    groups=['org/springframework','org/slf4j','ch/qos/logback','org/apache/tomcat','com/fasterxml','tools/jackson','com/zaxxer','io/micrometer','jakarta','org/apache/logging/log4j','org/jspecify','org/postgresql','org/yaml','commons-logging']
    jars=[str(f) for g in groups for f in (m2/g).rglob('*.jar') if not f.name.endswith(('-sources.jar','-javadoc.jar')) and '/1.7.36/' not in str(f) and 'maven-plugin' not in str(f)]
    if not jars or not any('postgresql-' in x for x in jars):raise SystemExit('Prepara las dependencias con mvn dependency:go-offline desde API/.')
    target=api/'target/local';classes=target/'classes';classes.mkdir(parents=True,exist_ok=True)
    classpath=os.pathsep.join(jars)
    sources=[str(f) for f in (api/'src/main/java').rglob('*.java')]
    subprocess.run(['javac','--release','17','-parameters','-cp',classpath,'-d',str(classes),*sources],check=True)
    env=os.environ.copy();env.update(TRANSPORTE_DB_URL=options.url,PORT=str(options.puerto),TRANSPORTE_BIND=env.get('TRANSPORTE_BIND','127.0.0.1'))
    cp=os.pathsep.join([str(classes),str(api/'src/main/resources'),classpath])
    print(f'Aplicación: http://127.0.0.1:{options.puerto}/ | PostgreSQL: '+options.url.split('?')[0],flush=True)
    os.execvpe('java',['java','-cp',cp,'com.transportemanints.TransporteManintsApplication'],env)

if __name__=='__main__':main()
