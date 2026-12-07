
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Diente de León | La magia de la naturaleza</title>

<style>
:root {
  --verde: #315c38;
  --verde-claro: #729b65;
  --crema: #fff9e9;
  --amarillo: #f5ce52;
  --texto: #354338;
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  scroll-behavior: smooth;
}

body {
  font-family: Georgia, 'Times New Roman', serif;
  background: var(--crema);
  color: var(--texto);
  line-height: 1.8;
}

header {
  background: linear-gradient(120deg, #254d32, #729b65);
  color: white;
  text-align: center;
  padding: 65px 20px;
}

header h1 {
  font-size: clamp(35px, 7vw, 65px);
  letter-spacing: 2px;
}

header p {
  font-size: 19px;
  margin-top: 10px;
}

nav {
  background: #25452e;
  padding: 15px;
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 18px;
  position: sticky;
  top: 0;
  z-index: 10;
}

nav a {
  color: white;
  text-decoration: none;
  font-size: 14px;
}

nav a:hover {
  color: var(--amarillo);
}

.hero {
  min-height: 430px;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  padding: 50px 20px;
  background:
  linear-gradient(rgba(20,45,25,.48), rgba(20,45,25,.55)),
  url("https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale.jpg")
  center/cover;
  color: white;
}

.hero div {
  max-width: 750px;
}

.hero h2 {
  font-size: clamp(30px, 5vw, 48px);
}

.hero p {
  font-size: 19px;
  margin-top: 15px;
}

.contenedor {
  max-width: 1150px;
  margin: auto;
  padding: 55px 22px;
}

section {
  scroll-margin-top: 85px;
}

.titulo {
  text-align: center;
  color: var(--verde);
  font-size: 34px;
  margin-bottom: 12px;
}

.subtitulo {
  text-align: center;
  margin-bottom: 35px;
  color: #71806d;
}

.tarjetas {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 24px;
}

.tarjeta {
  background: white;
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 5px 18px #00000012;
  transition: transform .3s;
}

.tarjeta:hover {
  transform: translateY(-5px);
}

.tarjeta img {
  width: 100%;
  height: 230px;
  object-fit: cover;
  display: block;
}

.tarjeta .contenido {
  padding: 22px;
}

.tarjeta h3 {
  color: var(--verde);
  margin-bottom: 10px;
}

.imagen-grande {
  width: 100%;
  max-height: 430px;
  object-fit: cover;
  border-radius: 18px;
  margin: 22px 0;
}

.dos-columnas {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 35px;
  align-items: center;
}

.dos-columnas img {
  width: 100%;
  border-radius: 18px;
}

ul {
  padding-left: 25px;
  margin: 15px 0;
}

li {
  margin-bottom: 9px;
}

.destacado {
  background: #e8f0df;
  border-left: 5px solid var(--verde-claro);
  padding: 22px;
  border-radius: 8px;
  margin: 25px 0;
}

.receta {
  background: white;
  padding: 30px;
  border-radius: 15px;
  margin-top: 20px;
  box-shadow: 0 4px 15px #00000010;
}

.receta h3 {
  color: var(--verde);
  margin: 15px 0;
}

.pasos {
  counter-reset: paso;
  list-style: none;
  padding: 0;
}

.pasos li {
  counter-increment: paso;
  margin: 15px 0;
  padding: 15px;
  background: #f1f5e9;
  border-radius: 8px;
}

.pasos li::before {
  content: counter(paso) ". ";
  color: var(--verde);
  font-weight: bold;
}

footer {
  text-align: center;
  padding: 35px 20px;
  background: #25452e;
  color: white;
}

footer a {
  color: #f5ce52;
}

.boton {
  display: inline-block;
  background: var(--verde);
  color: white;
  padding: 12px 22px;
  border-radius: 25px;
  text-decoration: none;
  margin-top: 18px;
}

@media(max-width:600px) {
  nav {
    gap: 12px;
  }
  nav a {
    font-size: 12px;
  }
  .contenedor {
    padding: 38px 16px;
  }
}
</style>
</head>

<body>

<header>
  <h1>🌼 Diente de León</h1>
  <p>Una pequeña planta con una gran historia en la naturaleza</p>
</header>

<nav>
  <a href="#inicio">Inicio</a>
  <a href="#caracteristicas">Características</a>
  <a href="#funciones">Funciones</a>
  <a href="#propiedades">Propiedades</a>
  <a href="#beneficios">Beneficios</a>
  <a href="#receta">Receta</a>
  <a href="#uso">Uso</a>
  <a href="#conseguir">Dónde conseguirlo</a>
  <a href="#conclusion">Conclusión</a>
</nav>

<div class="hero" id="inicio">
  <div>
    <h2>La belleza y los secretos del diente de león</h2>
    <p>
      Conocido por sus flores amarillas y sus delicadas semillas
      que viajan con el viento, el diente de león es una planta
      que destaca por sus usos alimenticios, tradicionales y ecológicos.
    </p>
    <a href="#caracteristicas" class="boton">Descubrir más</a>
  </div>
</div>

<!-- CARACTERÍSTICAS -->

<section class="contenedor" id="caracteristicas">
<h2 class="titulo">Características del diente de león</h2>
<p class="subtitulo">Conoce cómo es esta interesante planta.</p>

<div class="dos-columnas">
<div>
<p>
El diente de león, cuyo nombre científico es
<strong>Taraxacum officinale</strong>, es una planta herbácea
perteneciente a la familia Asteraceae, la misma familia
de las margaritas y los girasoles.
</p>

<p>
Es originaria de Eurasia, pero actualmente se encuentra
distribuida en muchas regiones del mundo, incluyendo
América y México.
</p>

<ul>
<li>Es una planta herbácea perenne.</li>
<li>Puede alcanzar aproximadamente entre 5 y 50 centímetros.</li>
<li>Sus hojas son verdes y tienen bordes dentados.</li>
<li>Sus flores son de color amarillo intenso.</li>
<li>Posee una raíz principal larga y profunda.</li>
<li>Sus semillas tienen pequeños filamentos blancos que ayudan a transportarlas con el viento.</li>
<li>Puede crecer en jardines, praderas y espacios abiertos.</li>
</ul>
</div>

<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale.jpg"
alt="Planta de diente de león">
</div>

<div class="tarjetas">

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale_flower.jpg" alt="Flor amarilla del diente de león">
<div class="contenido">
<h3>La flor</h3>
<p>Es amarilla y está formada por numerosas flores pequeñas agrupadas en una misma cabeza floral.</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale_leaf.jpg" alt="Hojas de diente de león">
<div class="contenido">
<h3>Las hojas</h3>
<p>Son verdes, alargadas y presentan bordes irregulares que recuerdan a pequeños dientes.</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale_seeds.jpg" alt="Semillas del diente de león">
<div class="contenido">
<h3>Las semillas</h3>
<p>Forman una esfera blanca y ligera. El viento puede transportarlas y favorecer la reproducción de la planta.</p>
</div>
</div>

</div>
</section>

<!-- FUNCIONES -->

<section class="contenedor" id="funciones">
<h2 class="titulo">Funciones del diente de león</h2>
<p class="subtitulo">Su importancia para el ambiente y las personas.</p>

<div class="tarjetas">

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_bee.jpg" alt="Abeja visitando una flor">
<div class="contenido">
<h3>1. Función ecológica</h3>
<p>
Sus flores proporcionan néctar y polen a las abejas
y otros insectos polinizadores. Esto contribuye
a la biodiversidad y al equilibrio de los ecosistemas.
</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_leaves.jpg" alt="Hojas verdes de diente de león">
<div class="contenido">
<h3>2. Función alimenticia</h3>
<p>
Sus hojas jóvenes se pueden consumir como verdura.
Las flores también se utilizan en algunas preparaciones
culinarias y sus raíces pueden tostarse y molerse.
</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale_root.jpg" alt="Raíz del diente de león">
<div class="contenido">
<h3>3. Función tradicional</h3>
<p>
En diferentes culturas se han utilizado sus hojas
y raíces en preparaciones tradicionales, como
infusiones y otros productos herbales.
</p>
</div>
</div>

</div>

<div class="destacado">
<strong>Importancia ambiental:</strong>
El diente de león puede crecer en distintos ambientes
y ayuda a ofrecer recursos alimenticios a insectos
polinizadores, especialmente cuando hay pocas flores.
</div>
</section>

<!-- PROPIEDADES -->

<section class="contenedor" id="propiedades">
<h2 class="titulo">Propiedades del diente de león</h2>
<p class="subtitulo">Componentes nutricionales y sustancias presentes en la planta.</p>

<div class="dos-columnas">
<div>
<h3>Propiedades nutricionales</h3>
<p>
Las hojas del diente de león contienen distintos nutrientes
que forman parte de una alimentación variada.
</p>

<ul>
<li><strong>Vitamina A:</strong> participa en el mantenimiento de la visión y el sistema inmunitario.</li>
<li><strong>Vitamina K:</strong> interviene en la coagulación normal de la sangre.</li>
<li><strong>Fibra:</strong> contribuye al funcionamiento digestivo.</li>
<li><strong>Calcio:</strong> participa en el mantenimiento de huesos y dientes.</li>
<li><strong>Hierro:</strong> es necesario para diversas funciones del organismo.</li>
<li><strong>Vitamina C:</strong> contribuye a la protección de las células y al funcionamiento inmunitario.</li>
</ul>
</div>

<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_greens.jpg" alt="Hojas frescas de diente de león">
</div>

<h3 style="margin-top:30px">Compuestos naturales</h3>

<div class="tarjetas">
<div class="tarjeta">
<div class="contenido">
<h3>Flavonoides</h3>
<p>Son compuestos vegetales estudiados por su actividad antioxidante.</p>
</div>
</div>

<div class="tarjeta">
<div class="contenido">
<h3>Inulina</h3>
<p>Es un tipo de fibra prebiótica presente principalmente en la raíz.</p>
</div>
</div>

<div class="tarjeta">
<div class="contenido">
<h3>Carotenoides</h3>
<p>Son pigmentos naturales que contribuyen al color de diferentes partes de la planta.</p>
</div>
</div>
</div>
</section>

<!-- BENEFICIOS -->

<section class="contenedor" id="beneficios">
<h2 class="titulo">Beneficios y usos tradicionales</h2>
<p class="subtitulo">Una planta aprovechada desde hace mucho tiempo.</p>

<img class="imagen-grande"
src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale_plant.jpg"
alt="Diente de león en su ambiente natural">

<p>
El diente de león ha formado parte de diferentes tradiciones
alimenticias y medicinales. Se han utilizado principalmente
sus hojas, flores y raíces.
</p>

<ul>
<li>Se consume como verdura en ensaladas y preparaciones cocinadas.</li>
<li>Se utiliza tradicionalmente para elaborar infusiones.</li>
<li>La raíz tostada puede utilizarse como sustituto del café.</li>
<li>Sus flores se aprovechan en algunas recetas artesanales.</li>
<li>Sus compuestos naturales son objeto de investigaciones científicas.</li>
</ul>

<div class="destacado">
<strong>Importante:</strong>
Aunque existen usos tradicionales e investigaciones preliminares,
no hay evidencia científica sólida que demuestre que el diente
de león cure enfermedades o sustituya medicamentos.
También puede causar alergias o interactuar con algunos medicamentos.
Su consumo medicinal debe consultarse con un profesional de salud.
</div>
</section>

<!-- RECETA -->

<section class="contenedor" id="receta">
<h2 class="titulo">Receta: ensalada de diente de león</h2>
<p class="subtitulo">Una manera sencilla de aprovechar sus hojas como alimento.</p>

<div class="dos-columnas">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_salad.jpg" alt="Ensalada de hojas verdes">

<div class="receta">
<h3>Ingredientes</h3>
<ul>
<li>1 taza de hojas jóvenes de diente de león, correctamente identificadas y aptas para consumo.</li>
<li>1 tomate mediano.</li>
<li>1/2 pepino.</li>
<li>1 cucharada de aceite de oliva.</li>
<li>Un poco de jugo de limón.</li>
<li>Una pizca de sal.</li>
</ul>

<h3>Preparación</h3>
<ol class="pasos">
<li>Lava cuidadosamente todas las verduras con agua potable.</li>
<li>Corta el tomate y el pepino en trozos pequeños.</li>
<li>Coloca las hojas de diente de león en un recipiente limpio.</li>
<li>Agrega el tomate y el pepino.</li>
<li>Añade el aceite de oliva y el jugo de limón.</li>
<li>Mezcla los ingredientes y sirve inmediatamente.</li>
</ol>

<p><strong>Resultado:</strong> una ensalada sencilla, fresca y con ingredientes vegetales.</p>
</div>
</div>

<div class="destacado">
No utilices plantas recolectadas en lugares contaminados,
cerca de carreteras o donde se hayan aplicado pesticidas.
Nunca consumas una planta silvestre sin identificación
botánica segura. Esta receta es alimenticia, no un tratamiento médico.
</div>
</section>

<!-- USO -->

<section class="contenedor" id="uso">
<h2 class="titulo">¿Cuántas personas utilizan el diente de león?</h2>
<p class="subtitulo">Su presencia en distintas culturas.</p>

<div class="dos-columnas">
<div>
<p>
El diente de león es conocido en numerosas regiones del mundo.
Se utiliza como alimento y también forma parte de prácticas
tradicionales de herbolaria en diferentes culturas.
</p>

<p>
Sin embargo, no existe un registro mundial confiable que
indique cuántas personas consumen específicamente esta planta.
Por esa razón, no sería correcto inventar una cifra de usuarios.
</p>

<p>
Su uso se encuentra documentado en distintas regiones de:
</p>

<ul>
<li>Europa.</li>
<li>América del Norte.</li>
<li>América Latina.</li>
<li>Asia.</li>
</ul>

<p>
Su consumo puede variar según las costumbres, disponibilidad
de la planta y tradiciones gastronómicas de cada comunidad.
</p>
</div>

<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Taraxacum_officinale_meadow.jpg" alt="Campo con dientes de león">
</div>

<div class="destacado">
<strong>Dato para la investigación:</strong>
Que una planta sea conocida internacionalmente no significa
que existan estadísticas sobre el número de personas que
la utilizan. Se necesitan estudios de consumo específicos
para establecer esa cantidad.
</div>
</section>

<!-- DÓNDE CONSEGUIR -->

<section class="contenedor" id="conseguir">
<h2 class="titulo">¿Dónde se consigue el diente de león?</h2>
<p class="subtitulo">Lugares donde puede encontrarse o adquirirse.</p>

<div class="tarjetas">

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_in_grass.jpg" alt="Diente de león en un jardín">
<div class="contenido">
<h3>Jardines y campos</h3>
<p>
Puede crecer de manera silvestre en jardines,
praderas y espacios abiertos.
</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_plant.jpg" alt="Planta de diente de león">
<div class="contenido">
<h3>Viveros</h3>
<p>
En algunos viveros se pueden encontrar semillas
o plantas para cultivar.
</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_herb_dried.jpg" alt="Hierba seca">
<div class="contenido">
<h3>Tiendas de productos herbales</h3>
<p>
Algunos establecimientos venden hojas y raíces
secas, así como productos elaborados con esta planta.
</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_seeds.jpg" alt="Semillas de diente de león">
<div class="contenido">
<h3>Tiendas de jardinería</h3>
<p>
Se pueden consultar semillas para cultivar
diente de león en casa.
</p>
</div>
</div>

</div>

<div class="destacado">
<strong>Precaución:</strong>
No recolectes plantas de lugares desconocidos,
contaminados o tratados con productos químicos.
Para consumirla, es preferible adquirirla de un
proveedor que garantice su identificación y limpieza.
</div>
</section>

<!-- CURIOSIDADES -->

<section class="contenedor" id="curiosidades">
<h2 class="titulo">Curiosidades del diente de león</h2>

<div class="tarjetas">

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_clock.jpg" alt="Esfera de semillas">
<div class="contenido">
<h3>Una esfera de semillas</h3>
<p>Después de florecer, sus semillas forman una esfera blanca que puede dispersarse con el viento.</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_yellow_flower.jpg" alt="Flor amarilla">
<div class="contenido">
<h3>Su nombre</h3>
<p>El nombre proviene del francés dent de lion, que significa diente de león, por la forma de sus hojas.</p>
</div>
</div>

<div class="tarjeta">
<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Bee_on_dandelion.jpg" alt="Abeja en una flor">
<div class="contenido">
<h3>Amiga de los polinizadores</h3>
<p>Sus flores ofrecen recursos alimenticios a diferentes insectos, incluyendo las abejas.</p>
</div>
</div>

</div>
</section>

<!-- CONCLUSIÓN -->

<section class="contenedor" id="conclusion">
<h2 class="titulo">Conclusión</h2>

<div class="dos-columnas">
<div>
<p>
El diente de león es mucho más que una planta que crece
en jardines y campos. Es una especie con características
botánicas interesantes, importancia ecológica y una larga
historia de aprovechamiento alimenticio y tradicional.
</p>

<p>
Sus hojas, flores y raíces tienen distintos usos.
Además, sus flores contribuyen a la alimentación
de insectos polinizadores y sus semillas facilitan
la reproducción de la especie.
</p>

<p>
Conocer esta planta nos permite valorar la biodiversidad
y comprender que incluso las especies pequeñas pueden
tener una gran importancia en la naturaleza.
</p>
</div>

<img src="https://commons.wikimedia.org/wiki/Special:FilePath/Dandelion_sunset.jpg" alt="Diente de león al atardecer">
</div>
</section>

<!-- FUENTES -->

<section class="contenedor" id="fuentes">
<h2 class="titulo">Fuentes de información</h2>
<p>Para elaborar esta investigación se consultaron las siguientes fuentes:</p>

<ul>
<li><a href="https://www.kew.org/plants/dandelion" target="_blank">Royal Botanic Gardens, Kew: Dandelion.</a></li>
<li><a href="https://www.nccih.nih.gov/health/dandelion" target="_blank">National Center for Complementary and Integrative Health: Dandelion.</a></li>
<li><a href="https://plants.ces.ncsu.edu/plants/taraxacum-officinale/" target="_blank">North Carolina State University: Taraxacum officinale.</a></li>
<li><a href="https://openknowledge.fao.org/3/cc5044en/cc5044en.pdf" target="_blank">FAO: Compendium of Forgotten Foods.</a></li>
<li><a href="https://www.minsalud.gov.co/sites/rid/Lists/BibliotecaDigital/RIDE/VS/PP/SA/vademecum-colombiano-plantas-medicinales.pdf" target="_blank">Ministerio de Salud de Colombia: Vademécum de plantas medicinales.</a></li>
</ul>
</section>

<footer>
<h2>🌼 Diente de León</h2>
<p>La naturaleza está llena de pequeños tesoros por descubrir.</p>
<p>Proyecto de investigación sobre plantas naturales.</p>
<p>© 2026 | Página educativa</p>
</footer>

</body>
</html>
