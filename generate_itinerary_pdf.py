from reportlab.lib.pagesizes import A4, landscape
from reportlab.lib import colors
from reportlab.lib.units import cm
from reportlab.platypus import SimpleDocTemplate, Table, TableStyle, Paragraph, Spacer
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.enums import TA_CENTER, TA_LEFT

OUTPUT = "Mundial_2026_Itinerary.pdf"

doc = SimpleDocTemplate(
    OUTPUT,
    pagesize=landscape(A4),
    leftMargin=1.2*cm, rightMargin=1.2*cm,
    topMargin=1.2*cm, bottomMargin=1.2*cm,
)

styles = getSampleStyleSheet()

title_style = ParagraphStyle("title", fontSize=16, fontName="Helvetica-Bold",
                              alignment=TA_CENTER, spaceAfter=6)
subtitle_style = ParagraphStyle("subtitle", fontSize=9, fontName="Helvetica",
                                 alignment=TA_CENTER, spaceAfter=10, textColor=colors.grey)

def cell(text, bold=False, size=8, color=colors.black, align=TA_LEFT):
    style = ParagraphStyle("c", fontSize=size, fontName="Helvetica-Bold" if bold else "Helvetica",
                           textColor=color, alignment=align, leading=10)
    return Paragraph(text, style)

NAVY   = colors.HexColor("#1a3a5c")
GOLD   = colors.HexColor("#c9a84c")
LIGHT  = colors.HexColor("#eef2f7")
WHITE  = colors.white
GAME   = colors.HexColor("#fff3cd")
TRAVEL = colors.HexColor("#e8f4ea")

header_style = ParagraphStyle("h", fontSize=8, fontName="Helvetica-Bold",
                               textColor=WHITE, alignment=TA_CENTER, leading=10)

headers = [
    cell("DATE", bold=True, color=WHITE, align=TA_CENTER),
    cell("DAY", bold=True, color=WHITE, align=TA_CENTER),
    cell("CITY", bold=True, color=WHITE, align=TA_CENTER),
    cell("HOTEL", bold=True, color=WHITE, align=TA_CENTER),
    cell("TRANSPORT", bold=True, color=WHITE, align=TA_CENTER),
    cell("MAIN ACTIVITIES", bold=True, color=WHITE, align=TA_CENTER),
    cell("GAME / KEY EVENT", bold=True, color=WHITE, align=TA_CENTER),
]

rows = [
    # Date, Day, City, Hotel, Transport, Activities, Game/Event
    ["Wed Jul 1",  "1",  "Fort Lauderdale", "Hilton FLL Marina",      "Car 1 pickup MIA 07:00",        "Arrive, pool, Las Olas stroll & dinner",                    "✈ El Al LY17 arrives"],
    ["Thu Jul 2",  "2",  "Fort Lauderdale", "Hilton FLL Marina",      "Car 1",                         "Everglades airboat tour · Pool · Water taxi · Cousin dinner","—"],
    ["Fri Jul 3",  "3",  "Fort Lauderdale", "Hilton FLL Marina",      "Car 1 → Hard Rock (~40 km)",    "Beach (8–10am) · Optional: Apex Shooting Range",            "⚽ GAME 32 — Hard Rock Stadium · KO 18:00 EDT"],
    ["Sat Jul 4",  "4",  "→ Orlando",       "Buena Vista Suites",     "Car 1, depart before 9am (~4h)","Check in · Disney Springs · July 4th fireworks",            "🇺🇸 July 4th"],
    ["Sun Jul 5",  "5",  "Orlando",         "Buena Vista Suites",     "Car 1",                         "Rock Springs tubing (leave 8:30am) · Andretti Karting",     "—"],
    ["Mon Jul 6",  "6",  "Orlando",         "Buena Vista Suites",     "Car 1",                         "SeaWorld Orlando — Mako, Kraken, Ice Breaker",              "—"],
    ["Tue Jul 7",  "7",  "→ Boston",        "Arcadian Hotel",         "Drop Car 1 ORL 11:00 · DL1580 · Pick up Car 2 BOS 14:30", "Arrive, rest, light dinner near hotel", "✈ DL1580 Orlando → Boston"],
    ["Wed Jul 8",  "8",  "Boston",          "Arcadian Hotel",         "Car 2 (~2h north)",             "Flume Gorge day trip · Cannon Mountain tram · North End dinner","—"],
    ["Thu Jul 9",  "9",  "Boston",          "Arcadian Hotel",         "Car 2 → Gillette (~50 km)",     "Leisure morning · Rest before game",                        "⚽ QUARTER-FINAL — Gillette Stadium · KO 16:00 EDT"],
    ["Fri Jul 10", "10", "→ New York",      "Sanctuary Hotel (NYC)",  "Car 2, depart by 10am · Drop LGA 17:00", "Check in · Midtown Manhattan",             "🚗 Boston → New York"],
    ["Sat Jul 11", "11", "Fly Home",        "—",                      "Taxi Sanctuary → JFK",          "Depart New York",                                           "✈ El Al LY26 → Israel"],
]

GAME_ROWS  = {2, 8}   # 0-indexed data rows (Fri Jul 3, Thu Jul 9)
TRAVEL_ROWS = {3, 6, 9, 10}  # travel/transit days

col_widths = [1.8*cm, 1.4*cm, 2.2*cm, 3.0*cm, 4.5*cm, 6.5*cm, 5.2*cm]

table_data = [headers]
for row in rows:
    table_data.append([cell(str(v)) for v in row])

table = Table(table_data, colWidths=col_widths, repeatRows=1)

row_colors = []
for i, _ in enumerate(rows):
    data_i = i + 1
    if i in GAME_ROWS:
        row_colors.append(("BACKGROUND", (0, data_i), (-1, data_i), GAME))
    elif i in TRAVEL_ROWS:
        row_colors.append(("BACKGROUND", (0, data_i), (-1, data_i), TRAVEL))
    elif i % 2 == 0:
        row_colors.append(("BACKGROUND", (0, data_i), (-1, data_i), LIGHT))
    else:
        row_colors.append(("BACKGROUND", (0, data_i), (-1, data_i), WHITE))

table.setStyle(TableStyle([
    # Header
    ("BACKGROUND",    (0, 0), (-1, 0), NAVY),
    ("ROWBACKGROUNDS",(0, 0), (-1, 0), [NAVY]),
    ("TEXTCOLOR",     (0, 0), (-1, 0), WHITE),
    # Grid
    ("GRID",          (0, 0), (-1, -1), 0.4, colors.HexColor("#cccccc")),
    ("LINEBELOW",     (0, 0), (-1, 0),  1.0, GOLD),
    # Padding
    ("TOPPADDING",    (0, 0), (-1, -1), 4),
    ("BOTTOMPADDING", (0, 0), (-1, -1), 4),
    ("LEFTPADDING",   (0, 0), (-1, -1), 5),
    ("RIGHTPADDING",  (0, 0), (-1, -1), 5),
    ("VALIGN",        (0, 0), (-1, -1), "MIDDLE"),
    *row_colors,
]))

legend_style = ParagraphStyle("leg", fontSize=7, fontName="Helvetica",
                               textColor=colors.grey, alignment=TA_LEFT)

legend = Paragraph(
    "⚽ Game day &nbsp;&nbsp; ✈ Flight &nbsp;&nbsp; 🚗 Drive day &nbsp;&nbsp; "
    "<font color='#b8860b'>■</font> Game day &nbsp;&nbsp; "
    "<font color='#4a7c59'>■</font> Travel/transit day",
    legend_style
)

elements = [
    Paragraph("Mundial 2026 — Bar Mitzvah Trip Itinerary", title_style),
    Paragraph("Fort Lauderdale · Orlando · Boston · New York  |  Jul 1–11, 2026  |  4 travellers", subtitle_style),
    table,
    Spacer(1, 0.3*cm),
    legend,
]

doc.build(elements)
print(f"PDF created: {OUTPUT}")
