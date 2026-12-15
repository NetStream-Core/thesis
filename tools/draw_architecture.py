"""Draw original editable SVG diagrams from the inspected project structure."""
from html import escape
from pathlib import Path

OUT = Path(__file__).resolve().parents[1] / 'assets' / 'diagrams'
OUT.mkdir(parents=True, exist_ok=True)


class Diagram:
    def __init__(self, height):
        self.height = height
        self.nodes = []
        self.edges = []

    def box(self, x, y, lines, width=290, height=110):
        content = f'<rect x="{x}" y="{y}" width="{width}" height="{height}" rx="8" fill="white" stroke="black" stroke-width="2"/>'
        first = y + height / 2 - (len(lines) - 1) * 17 + 9
        for i, line in enumerate(lines):
            content += f'<text x="{x + width / 2}" y="{first + i * 34}" text-anchor="middle">{escape(line)}</text>'
        self.nodes.append(content)

    def arrow(self, points, label=None, label_at=None, dashed=False, both=False):
        path = ' '.join(f'{x},{y}' for x, y in points)
        dash = ' stroke-dasharray="9 6"' if dashed else ''
        start = ' marker-start="url(#start)"' if both else ''
        self.edges.append(f'<polyline points="{path}" fill="none" stroke="black" stroke-width="2" marker-end="url(#end)"{start}{dash}/>')
        if label:
            x, y = label_at
            self.edges.append(f'<text x="{x}" y="{y}" text-anchor="middle" style="paint-order:stroke;stroke:white;stroke-width:7;stroke-linejoin:round">{escape(label)}</text>')

    def note(self, x, y, text):
        self.nodes.append(f'<text x="{x}" y="{y}" text-anchor="middle">{escape(text)}</text>')

    def save(self, name):
        svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="1000" height="{self.height}" viewBox="0 0 1000 {self.height}">
<title>{escape(name)}</title>
<defs>
<marker id="end" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="10" markerHeight="10" orient="auto-start-reverse"><path d="M 0 0 L 10 5 L 0 10 z" fill="black"/></marker>
<marker id="start" viewBox="0 0 10 10" refX="1" refY="5" markerWidth="10" markerHeight="10" orient="auto"><path d="M 10 0 L 0 5 L 10 10 z" fill="black"/></marker>
</defs>
<rect width="1000" height="{self.height}" fill="white"/>
<g font-family="Times New Roman" font-size="27" fill="black">
{''.join(self.edges)}
{''.join(self.nodes)}
</g></svg>'''
        (OUT / f'{name}.svg').write_text(svg, encoding='utf-8')


# Telemetry and detections are separate paths and consumer groups.
d = Diagram(1100)
d.box(355, 20, ['Агент Rust + eBPF', 'Потоки / DNS'])
d.box(355, 190, ['OTel Edge', 'Приём OTLP'])
d.box(355, 360, ['Kafka', 'События / метрики'])
d.box(20, 550, ['OTel Gateway', 'Группа хранения'])
d.box(690, 550, ['Онлайн-детектор', 'Отдельная группа'])
d.box(20, 770, ['ClickHouse', 'Данные и детекции'])
d.box(690, 770, ['Kafka', 'Топик детекций'])
d.box(20, 960, ['Grafana', 'Панели наблюдения'])
d.box(690, 960, ['Backend Go', 'Инциденты / алерты'])
d.arrow([(500, 130), (500, 190)], 'OTLP', (560, 168))
d.arrow([(500, 300), (500, 360)])
d.arrow([(355, 415), (165, 415), (165, 550)])
d.arrow([(645, 415), (835, 415), (835, 550)], 'События', (835, 505))
d.arrow([(165, 660), (165, 770)], 'Запись', (225, 723))
d.arrow([(835, 660), (835, 770)], 'JSON', (890, 723))
d.arrow([(690, 825), (310, 825)], 'Kafka → ClickHouse', (500, 798))
d.arrow([(165, 880), (165, 960)])
d.arrow([(835, 880), (835, 960)])
d.save('data-plane')

# API protection capability is shown separately from incomplete agent mTLS.
d = Diagram(1000)
d.box(20, 30, ['Оператор', 'REST API'])
d.box(690, 30, ['Агент Rust', 'Клиент управления'])
d.box(355, 270, ['Backend Go', 'Реестры и API'])
d.box(20, 530, ['PostgreSQL', 'Состояние / версии'])
d.box(690, 530, ['S3-хранилище', 'Артефакты моделей'])
d.box(355, 790, ['ML-клиент', 'Подпись / проверка'])
d.arrow([(165, 140), (165, 325), (355, 325)], 'Запросы', (165, 235))
d.arrow([(835, 140), (835, 325), (645, 325)], 'Конфигурация / ACK', (800, 230), dashed=True, both=True)
d.arrow([(400, 380), (400, 450), (165, 450), (165, 530)], both=True)
d.arrow([(600, 380), (600, 450), (835, 450), (835, 530)], 'URI / метаданные', (760, 425), dashed=True)
d.arrow([(500, 790), (500, 380)], 'Каталог моделей', (500, 685), both=True)
d.arrow([(645, 845), (835, 845), (835, 640)], 'Артефакт', (835, 735), both=True)
d.note(500, 955, 'Пунктир: управляющие сведения, не телеметрия')
d.save('control-plane')

# All generic quarantine checks reside in XDP in the supplied code.
d = Diagram(1100)
d.note(500, 40, 'Ядро Linux')
d.box(20, 80, ['Входящий пакет', 'XDP'])
d.box(690, 80, ['Исходящий пакет', 'TC'])
d.box(20, 260, ['Проверка карантина', 'Адрес src или dst'])
d.box(690, 260, ['Разбор IPv4', 'TCP / UDP / ICMP'])
d.box(20, 450, ['Разбор IPv4', 'TCP / UDP / ICMP'])
d.box(690, 450, ['DNS / список', 'Пропуск или drop'])
d.box(355, 650, ['eBPF-карты / события', 'Счётчики и DNS'])
d.box(355, 840, ['Пользовательский Rust', 'Дельты / признаки DNS'])
d.box(355, 1000, ['Экспорт OTLP'], height=75)
d.arrow([(165, 190), (165, 260)])
d.arrow([(165, 370), (165, 450)])
d.arrow([(835, 190), (835, 260)])
d.arrow([(835, 370), (835, 450)])
d.arrow([(165, 560), (165, 600), (500, 600), (500, 650)], 'DNS / список', (300, 582))
d.arrow([(835, 560), (835, 705), (645, 705)])
d.arrow([(500, 760), (500, 840)])
d.arrow([(500, 950), (500, 1000)])
d.note(200, 820, 'Ядро → userspace')
d.save('sensor')

# Two implementations of the feature specification, not one shared computation.
d = Diagram(1140)
d.note(165, 35, 'Офлайн: обучение')
d.note(835, 35, 'Онлайн: применение')
d.box(20, 70, ['ClickHouse / разметка', 'Экспорт в Parquet'])
d.box(20, 250, ['Разбиение по run_id', 'train / val / test'])
d.box(20, 430, ['Пакетный расчёт', 'build_features'])
d.box(20, 610, ['Обучение на train', 'Выбор по val'])
d.box(20, 790, ['Оценка на test', 'Экспорт модели'])
d.box(690, 70, ['Kafka', 'События агента'])
d.box(690, 250, ['Декодирование OTLP', 'Разделение по host_id'])
d.box(690, 430, ['Накопитель окон', 'WindowAccumulator'])
d.box(690, 610, ['Модель / ONNX', 'score и is_attack'])
d.box(690, 790, ['Kafka', 'Детекции'])
d.box(355, 1000, ['Реестр моделей', 'SHA-256 / Ed25519'])
for x in [165, 835]:
    for y in [180, 360, 540, 720]:
        d.arrow([(x, y), (x, y + 70)])
d.arrow([(310, 485), (690, 485)], '29 признаков', (500, 455), dashed=True, both=True)
d.arrow([(165, 900), (165, 1055), (355, 1055)], 'Публикация', (165, 975))
d.arrow([(645, 1055), (990, 1055), (990, 665), (980, 665)], dashed=True)
d.note(500, 950, 'Пунктир: спецификация / загрузка модели')
d.save('ml-lifecycle')
print('Created 4 editable SVG diagrams in', OUT)
