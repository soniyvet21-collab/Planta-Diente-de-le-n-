<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Diente de León</title>
</head>
<body style="text-align:center; font-family: Arial; background-color: #fffbe6;">

  <h1 style="color: green;">EL DIENTE DE LEÓN</h1>
  <p><b>Taraxacum officinale</b> - La planta que todos pisan y pocos conocen</p>

  <!-- AQUÍ VA TU IMAGEN -->
  <!-- Guarda la imagen que te hice con el nombre diente-de-leon.jpg -->
  <img src="diente-de-leon.jpg" alt="Diente de león" width="400">

  <h2>¿Qué es?</h2>
  <p>Es una planta silvestre de flor amarilla que ayuda a la digestión y a limpiar el cuerpo.</p>

  <h2>Beneficios</h2>
  <p>✔ Ayuda al hígado ✔ Mejora la digestión ✔ Tiene mucha vitamina C</p>

  <h3 style="color: green; font-style: italic;">
    "Hasta la planta más pequeña puede tener un gran poder para cuidar nuestra salud."
  </h3>

</body>
</html>
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT

doc = Document()
style = doc.styles['Normal']
style.font.name = 'Arial'
style.font.size = Pt(12)

# ===== PORTADA =====
titulo = doc.add_heading('EL DIENTE DE LEÓN', level=0)
titulo.alignment = WD_ALIGN_PARAGRAPH.CENTER
for run in titulo.runs:
    run.font.color.rgb = RGBColor(0, 128, 0)

sub = doc.add_paragraph('Taraxacum officinale')
sub.alignment = WD_ALIGN_PARAGRAPH.CENTER
sub2 = doc.add_paragraph('La planta medicinal que nace en todas partes y casi nadie valora')
sub2.alignment = WD_ALIGN_PARAGRAPH.CENTER
doc.add_paragraph('[ETIQUETA IMAGEN PORTADA: Campo lleno de dientes de león amarillos]').bold = True

# ===== 1. FICHA CIENTIFICA =====
doc.add_heading('1. Ficha científica y origen', level=1)
doc.add_paragraph('El diente de león es una planta que viene de Europa y Asia, pero hoy crece en casi todo el mundo, en América, México, jardines, campos, banquetas y montañas. Los antiguos egipcios, griegos y chinos ya la usaban hace más de 2,000 años como medicina.')

tabla1 = doc.add_table(rows=1, cols=2)
tabla1.style = 'Light Grid Accent 1'
tabla1.alignment = WD_TABLE_ALIGNMENT.CENTER
tabla1.rows[0].cells[0].text = 'Dato'
tabla1.rows[0].cells[1].text = 'Información'
datos1 = [
    ('Nombre científico', 'Taraxacum officinale'),
    ('Nombre común', 'Diente de león, achicoria amarga, corona de fraile'),
    ('Familia', 'Asteraceae (la misma que la manzanilla y el girasol)'),
    ('Reino', 'Plantae'),
    ('Altura', 'De 10 a 40 cm'),
    ('Clima', 'Frío, templado y cálido, aguanta casi todo'),
    ('Época de floración', 'Primavera y verano, pero puede florecer todo el año'),
]
for a,b in datos1:
    f = tabla1.add_row().cells
    f[0].text = a
    f[1].text = b
doc.add_paragraph('[ETIQUETA IMAGEN 1: Planta completa con nombre de sus partes]').bold = True

# ===== 2. CARACTERISTICAS =====
doc.add_heading('2. Características completas de la planta', level=1)
doc.add_heading('Flor', level=2)
doc.add_paragraph('Es amarilla, redonda y brillante. Cuando se seca se convierte en una esfera blanca de pelitos que vuelan con el viento y así nacen nuevas plantas. Cada bolita puede tener más de 100 semillas.')
doc.add_heading('Hojas', level=2)
doc.add_paragraph('Son verdes, largas, con bordes en forma de dientes de león. Por eso le pusieron ese nombre. Son amargas, pero se pueden comer tiernas en ensalada.')
doc.add_heading('Tallo', level=2)
doc.add_paragraph('Es hueco, sin hojas, de color verde claro y cuando se corta sale un líquido blanco que se llama látex. Sirve para quitar verrugas según la medicina tradicional.')
doc.add_heading('Raíz', level=2)
doc.add_paragraph('Es larga, gruesa y de color café por fuera y blanca por dentro. Puede medir hasta 30 cm. Es la parte más medicinal y se usa para hacer té y café de diente de león.')
doc.add_paragraph('[ETIQUETA IMAGEN 2: Flor, hojas, tallo y raíz por separado]').bold = True

# ===== 3. FUNCION =====
doc.add_heading('3. ¿Cuál es su función en la naturaleza y en el cuerpo?', level=1)
doc.add_paragraph('En la naturaleza: Limpia la tierra, atrae abejas y mariposas para polinizar, y sus raíces aflojan la tierra dura para que otras plantas puedan crecer.')
doc.add_paragraph('En el cuerpo: Funciona como diurético natural (ayuda a orinar), digestivo (ayuda a que la comida se digiera mejor), depurativo (ayuda a limpiar el hígado y la sangre) y laxante suave.')
doc.add_paragraph('[ETIQUETA IMAGEN 3: Abeja en una flor de diente de león]').bold = True

# ===== 4. QUIENES LA UTILIZAN =====
doc.add_heading('4. ¿Quiénes la utilizan y cómo se utiliza?', level=1)
quienes = [
    'Herbolarios y curanderos: la usan en tés y jarabes.',
    'Doctores naturistas: la recomiendan para el hígado y la digestión.',
    'Cocineros y chefs: usan las hojas en ensaladas y las flores para hacer miel y mermelada.',
    'Farmacéuticas: hacen cápsulas, gotas y pomadas con ella.',
    'Familias y abuelitos: la usan en remedios caseros desde hace muchos años.',
    'Industria cosmética: la usan en cremas para la piel y el acné.'
]
for q in quienes:
    doc.add_paragraph(q, style='List Bullet')
doc.add_paragraph('Formas de uso: En té, en ensalada, en jugo verde, en cápsulas, en pomada y en café de raíz tostada.')
doc.add_paragraph('[ETIQUETA IMAGEN 4: Personas usando diente de león en cocina y medicina]').bold = True

# ===== 5. QUE CONTIENE =====
doc.add_heading('5. ¿Qué contiene la planta? Composición completa', level=1)
doc.add_paragraph('Por cada 100 gramos de hojas frescas:')
tabla2 = doc.add_table(rows=1, cols=2)
tabla2.style = 'Light Grid Accent 1'
tabla2.alignment = WD_TABLE_ALIGNMENT.CENTER
tabla2.rows[0].cells[0].text = 'Componente'
tabla2.rows[0].cells[1].text = 'Cantidad / Porcentaje'
datos2 = [
    ('Agua', '86%'),
    ('Carbohidratos', '9.2 g - 9.2%'),
    ('Fibra', '3.5 g - 3.5%'),
    ('Proteína', '2.7 g - 2.7%'),
    ('Grasa', '0.7 g - 0.7%'),
    ('Calorías', '45 kcal'),
    ('Vitamina A', '10,161 UI - 338% de lo que necesitas al día'),
    ('Vitamina C', '35 mg - 58%'),
    ('Vitamina K', '778 mcg - 649%'),
    ('Vitamina B6', '0.25 mg'),
    ('Vitamina E', '3.4 mg'),
    ('Calcio', '187 mg - 19%'),
    ('Hierro', '3.1 mg - 17%'),
    ('Potasio', '397 mg - 11%'),
    ('Magnesio', '36 mg - 9%'),
    ('Fósforo', '66 mg'),
    ('Zinc', '0.4 mg'),
    ('Inulina', 'Ayuda a la digestión y a los probióticos'),
    ('Antioxidantes', 'Betacaroteno, luteína y flavonoides'),
    ('Sustancias amargas', 'Taraxacina, ayuda al hígado'),
]
for a,b in datos2:
    f = tabla2.add_row().cells
    f[0].text = a
    f[1].text = b
doc.add_paragraph('[ETIQUETA IMAGEN 5: Dibujo de vitaminas, minerales y antioxidantes]').bold = True

# ===== 6. BENEFICIOS =====
doc.add_heading('6. Beneficios y para qué sirve', level=1)
beneficios = [
    '1. Ayuda al hígado: Limpia y protege el hígado de grasas y toxinas.',
    '2. Mejora la digestión: Quita el dolor de estómago, gases y estreñimiento.',
    '3. Diurético natural: Ayuda a eliminar líquidos retenidos y a limpiar los riñones.',
    '4. Fortalece los huesos: Por su calcio y vitamina K.',
    '5. Sube las defensas: Por su vitamina C y antioxidantes.',
    '6. Ayuda contra la anemia: Por su hierro.',
    '7. Cuida la piel: Ayuda con acné, manchas y eczema.',
    '8. Controla el azúcar: Puede ayudar a que el azúcar en la sangre no suba tanto.',
    '9. Da energía: Por sus vitaminas y minerales.',
    '10. Ayuda a bajar de peso: Porque quita líquidos y mejora la digestión, junto con dieta y ejercicio.'
]
for b in beneficios:
    doc.add_paragraph(b, style='List Bullet')
doc.add_paragraph('[ETIQUETA IMAGEN 6: Cuerpo humano con los beneficios marcados]').bold = True

# ===== 7. TIPOS =====
doc.add_heading('7. Tipos de diente de león', level=1)
tipos = [
    'Diente de león común (Taraxacum officinale): El más conocido, flor amarilla.',
    'Diente de león rojo (Taraxacum erythrospermum): Semillas rojizas.',
    'Diente de león de hojas anchas: Se cultiva para ensaladas.',
    'Diente de león japonés: Se usa mucho en Japón como medicina.'
]
for t in tipos:
    doc.add_paragraph(t, style='List Bullet')
doc.add_paragraph('[ETIQUETA IMAGEN 7: Diferentes tipos de diente de león]').bold = True

# ===== 8. COMO SEMBRARLO =====
doc.add_heading('8. ¿Cómo se siembra y se cuida?', level=1)
doc.add_paragraph('1. Se siembra con semillas en tierra húmeda y con sol. 2. Se riega 2 veces por semana. 3. No necesita abono especial. 4. En 2 meses ya tiene flores. 5. Se corta y vuelve a crecer solo.')
doc.add_paragraph('[ETIQUETA IMAGEN 8: Niño sembrando diente de león en maceta]').bold = True

# ===== 9. RECETAS =====
doc.add_heading('9. Recetas: Té, ensalada y café', level=1)
doc.add_heading('A) Té de hojas', level=2)
doc.add_paragraph('Necesitas: 1 cucharada de hojas secas, 1 taza de agua, miel al gusto. Hierve el agua, échale las hojas, tápalo 5-10 minutos, cuélalo y tómalo tibio.')
doc.add_heading('B) Té de raíz', level=2)
doc.add_paragraph('Necesitas: 1 cucharadita de raíz seca y picada, 1 taza de agua. Hierve 10 minutos a fuego bajo, cuela y toma. Es más fuerte y amargo, ayuda más al hígado.')
doc.add_heading('C) Ensalada', level=2)
doc.add_paragraph('Lava hojas tiernas, mézclalas con jitomate, pepino, limón y un poquito de sal. Es rica en vitaminas.')
doc.add_paragraph('[ETIQUETA IMAGEN 9: Taza de té, ensalada y café de diente de león]').bold = True

# ===== 10. PRECAUCIONES =====
doc.add_heading('10. Precauciones - ¿Quién no debe tomarlo mucho?', level=1)
doc.add_paragraph('No deben tomarlo en exceso las personas alérgicas a la manzanilla, las embarazadas, las personas con piedras en la vesícula o que toman medicamentos para la presión o diuréticos, sin preguntarle primero a un doctor. Tampoco se debe recoger de la calle si tiene pesticidas o si orinan los perros.')
doc.add_paragraph('[ETIQUETA IMAGEN 10: Signo de precaución y doctor]').bold = True

# ===== FRASE FINAL =====
doc.add_heading('Frase final', level=1)
frase = doc.add_paragraph('"El diente de león nos enseña que hasta la planta más pequeña, que muchos creen que es solo una hierba mala, puede ser un tesoro para la salud, la naturaleza y la vida. No juzgues por su apariencia, porque lo más humilde a veces es lo que más nos ayuda."')
frase.alignment = WD_ALIGN_PARAGRAPH.CENTER
for run in frase.runs:
    run.italic = True
    run.font.size = Pt(14)
    run.font.color.rgb = RGBColor(0, 128, 0)

doc.add_paragraph('Fuentes: Libros de plantas medicinales, herbolaria mexicana y tablas de nutrición.', style='Intense Quote')

doc.save('Diente_de_Leon_COMPLETO.docx')
print('¡Listo! Se creó: Diente_de_Leon_COMPLETO.docx')
