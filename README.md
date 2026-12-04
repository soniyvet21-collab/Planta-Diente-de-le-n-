
# 1. Instala esto si no lo tienes
# pip install python-docx

from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT

# Crear documento de Word
doc = Document()

# ---- ESTILO GENERAL ----
style = doc.styles['Normal']
style.font.name = 'Arial'
style.font.size = Pt(12)

# ---- TITULO PRINCIPAL ----
titulo = doc.add_heading('EL DIENTE DE LEÓN', level=0)
titulo.alignment = WD_ALIGN_PARAGRAPH.CENTER
for run in titulo.runs:
    run.font.color.rgb = RGBColor(0, 128, 0)

sub = doc.add_paragraph('Taraxacum officinale - La planta que todos pisan y pocos conocen')
sub.alignment = WD_ALIGN_PARAGRAPH.CENTER

# Para poner imagen, guarda tu foto como "imagen1.jpg" en la misma carpeta
# y quita el # de la siguiente linea:
# doc.add_picture('imagen1.jpg', width=Inches(3.5))

# ---- 1. FUNCION ----
doc.add_heading('1. ¿Qué es y cuál es su función?', level=1)
doc.add_paragraph('Es una planta silvestre de flor amarilla que nace en jardines, campos y banquetas. Su función en la naturaleza es limpiar la tierra y atraer abejas. En el cuerpo, se usa desde hace muchos años como planta medicinal para ayudar a la digestión y a limpiar el organismo.')
doc.add_paragraph('[ETIQUETA IMAGEN 1: Planta completa de diente de león]').bold = True

# ---- 2. CARACTERISTICAS ----
doc.add_heading('2. Características de la planta', level=1)
caracteristicas = [
    'Flor amarilla brillante que al secarse se convierte en una bolita blanca que vuela con el viento.',
    'Hojas verdes, largas y con piquitos como dientes de león, por eso su nombre.',
    'Tallo hueco y sin hojas, con un líquido blanco por dentro.',
    'Raíz larga y gruesa, color café, que se usa para hacer té.',
    'Crece en casi todos lados y no necesita muchos cuidados.'
]
for c in caracteristicas:
    doc.add_paragraph(c, style='List Bullet')
doc.add_paragraph('[ETIQUETA IMAGEN 2: Hojas, tallo y raíz del diente de león]').bold = True

# ---- 3. COMO SE UTILIZA ----
doc.add_heading('3. ¿Cómo se utiliza y quiénes la utilizan?', level=1)
doc.add_paragraph('La utilizan los herbolarios, los abuelitos, las personas que hacen remedios naturales y hasta los chefs. Se utiliza en té, en ensalada con sus hojas tiernas y en remedios como cápsulas o jarabes.')
doc.add_paragraph('[ETIQUETA IMAGEN 3: Personas preparando té y ensalada]').bold = True

# ---- 4. BENEFICIOS ----
doc.add_heading('4. ¿Para qué sirve y cuáles son sus beneficios?', level=1)
beneficios = [
    'Ayuda a hacer mejor la digestión.',
    'Ayuda a orinar más y a eliminar líquidos retenidos.',
    'Ayuda al hígado a trabajar mejor.',
    'Tiene mucha vitamina C y ayuda a las defensas.',
    'Ayuda a que no te estriñas por su fibra.',
    'Cuida la piel y ayuda con granitos.'
]
for b in beneficios:
    doc.add_paragraph(b, style='List Bullet')
doc.add_paragraph('[ETIQUETA IMAGEN 4: Beneficios del diente de león en el cuerpo]').bold = True

# ---- 5. QUE CONTIENE - TABLA ----
doc.add_heading('5. ¿Qué contiene la planta?', level=1)
doc.add_paragraph('Por cada 100 gramos de hojas de diente de león tiene más o menos:')

tabla = doc.add_table(rows=1, cols=2)
tabla.style = 'Light Grid Accent 1'
tabla.alignment = WD_TABLE_ALIGNMENT.CENTER
encabezado = tabla.rows[0].cells
encabezado[0].text = 'Lo que contiene'
encabezado[1].text = 'Porcentaje / Cantidad'

datos = [
    ('Agua', '86%'),
    ('Carbohidratos', '9.2%'),
    ('Fibra', '3.5%'),
    ('Proteína', '2.7%'),
    ('Vitamina A', 'Muy alta, ayuda a la
  
