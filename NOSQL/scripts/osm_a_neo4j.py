#!/usr/bin/env python3
"""Transforma un extracto OSM PBF depurado a CSV de importacion masiva Neo4j.
No modifica PBF ni bases de datos. Requiere: pip install osmium.
"""
import argparse
import csv
import math
from pathlib import Path
import osmium

EARTH_RADIUS_M = 6371008.8

def distance_m(lat1, lon1, lat2, lon2):
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dp = p2 - p1
    dl = math.radians(lon2 - lon1)
    a = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * EARTH_RADIUS_M * math.asin(min(1.0, math.sqrt(a)))

def clean(value):
    return str(value or '').replace('\r', ' ').replace('\n', ' ')

class RoadCsvExporter(osmium.SimpleHandler):
    def __init__(self, node_writer, edge_writer):
        super().__init__()
        self.node_writer = node_writer
        self.edge_writer = edge_writer
        self.nodes = 0
        self.ways = 0
        self.edges = 0
        self.missing_segments = 0

    def node(self, node):
        if node.location.valid():
            self.node_writer.writerow((node.id, f'{node.location.lat:.7f}', f'{node.location.lon:.7f}'))
            self.nodes += 1

    def way(self, way):
        self.ways += 1
        tags = way.tags
        direction = tags.get('oneway', '').strip().lower()
        # En OSM, una rotonda puede ser unidireccional sin oneway explicito.
        if not direction and tags.get('junction', '') in ('roundabout', 'circular'):
            direction = 'yes'
        if direction in ('yes', 'true', '1'):
            directions = (1,)
        elif direction == '-1':
            directions = (-1,)
        else:
            # Para el modelo academico, reversible/alternating/no etiquetado
            # se representa en ambos sentidos (requiere validacion posterior).
            directions = (1, -1)

        attrs = tuple(clean(tags.get(key, '')) for key in (
            'highway', 'name', 'ref', 'maxspeed', 'maxweight', 'maxheight',
            'maxwidth', 'maxlength', 'maxaxleload', 'hgv', 'access',
            'motor_vehicle', 'surface', 'oneway', 'junction',
            'access:conditional', 'motor_vehicle:conditional', 'hgv:conditional',
        ))
        refs = way.nodes
        for i in range(len(refs) - 1):
            a, b = refs[i], refs[i + 1]
            if a.ref == b.ref or not a.location.valid() or not b.location.valid():
                self.missing_segments += 1
                continue
            length = distance_m(a.location.lat, a.location.lon, b.location.lat, b.location.lon)
            for sign in directions:
                start, end = (a.ref, b.ref) if sign == 1 else (b.ref, a.ref)
                self.edge_writer.writerow((start, end, int(way.id), i, round(length, 3), *attrs))
                self.edges += 1

def main():
    p = argparse.ArgumentParser(description='OSM PBF a CSV para Neo4j')
    p.add_argument('pbf', type=Path)
    p.add_argument('--output', type=Path, default=Path('neo4j_import'))
    args = p.parse_args()
    if not args.pbf.is_file():
        p.error(f'No existe: {args.pbf}')
    args.output.mkdir(parents=True, exist_ok=True)
    with (args.output / 'nodes.csv').open('w', newline='', encoding='utf-8') as nf, \
         (args.output / 'segments.csv').open('w', newline='', encoding='utf-8') as ef:
        nw, ew = csv.writer(nf), csv.writer(ef)
        nw.writerow(('osm_id:ID(OSM_NODE)', 'lat:double', 'lon:double'))
        ew.writerow((':START_ID(OSM_NODE)', ':END_ID(OSM_NODE)',
                     'osm_way_id:long', 'segment_index:int', 'distance_m:double',
                     'highway', 'name', 'ref', 'maxspeed', 'maxweight', 'maxheight',
                     'maxwidth', 'maxlength', 'maxaxleload', 'hgv', 'access',
                     'motor_vehicle', 'surface', 'oneway', 'junction',
                     'access_conditional', 'motor_vehicle_conditional',
                     'hgv_conditional'))
        exporter = RoadCsvExporter(nw, ew)
        exporter.apply_file(str(args.pbf), locations=True, idx='flex_mem')
    print(f'Nodos: {exporter.nodes:,}; ways: {exporter.ways:,}; relaciones dirigidas: {exporter.edges:,}')
    print(f'Pares invalidos omitidos: {exporter.missing_segments:,}')
    print(f'CSV: {args.output.resolve()}')

if __name__ == '__main__':
    main()
