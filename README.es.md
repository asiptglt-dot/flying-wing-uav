# UAV de ala volante

Proyecto de investigación de Bachillerato (Astileku Ikastola, Portugalete, 2025–2026) de Asier Álvarez González. Trata el diseño y la fabricación parcial, mediante impresión 3D, de un UAV de ala volante sin cola inspirado en el B-2 Spirit.

[Read in English](README.md)

[![Render del ala volante (haz clic para abrir el visor 3D interactivo)](docs/img/render.jpg)](https://a360.co/4tJ0Mno)

**[Abrir el modelo 3D interactivo en el visor de Autodesk](https://a360.co/4tJ0Mno)** (no hace falta cuenta)

## El avión

- Diseñado en Autodesk Fusion 360 tras varias iteraciones.
- Envergadura de 1,39 m (1,48 m con winglets) y superficie alar de unos 0,21 m².
- Perfil Boeing Vertol V(1.95)3009-1.25 en las puntas, con secciones más gruesas hacia el centro para alojar la turbina.
- Turbina con motor eléctrico sin escobillas dentro del ala, elevones, flaps ranurados y winglets integrados.
- Estructura interna en celosía para ahorrar material al imprimir las piezas en PLA. Se llegaron a imprimir algunas.

Quedan pendientes la estabilidad longitudinal, la masa real del avión y los ensayos en vuelo.

## Modelo 3D

[`design/flying_wing.stl`](design/flying_wing.stl) es el avión completo en una sola malla, en milímetros (1484 × 557 × 105 mm con los winglets). GitHub lo muestra en un visor 3D: abre el archivo y arrastra para girarlo.

[`design/flying_wing_step.zip`](design/flying_wing_step.zip) contiene el modelo CAD en formato STEP (AP214), que se abre en Fusion, SolidWorks, CATIA, FreeCAD y casi cualquier programa CAD. Lleva las 40 piezas impresas como componentes separados y con nombre. Las piezas que acaban en `_R` son del ala derecha, y las que acaban en `_L`, de la izquierda. No incluye el motor, la hélice ni los servos.

| Pieza | Descripción |
|---|---|
| `Centre_Nose` | Punta del cuerpo central |
| `Centre_Body_Upper / Centre_Body_Lower` | Mitades superior e inferior del cuerpo central |
| `Centre_Tail` | Parte trasera del cuerpo central |
| `Wing_Inner, Wing_Mid, Wing_MidOuter, Wing_Outer` | Tramos del ala, de la raíz a la punta |
| `Wing_Joint_Rib` | Costilla maciza en la unión entre dos tramos del ala |
| `Winglet` | Winglet integrado |
| `Winglet_Pin_1, _2` | Pasadores que unen el winglet al ala |
| `Elevon_1, _2, _3` | Tramos del elevón |
| `Flap` | Flap ranurado |
| `Flap_Hinge_Arm_1, _2` | Brazos de bisagra del flap (el 1 es el más cercano al centro) |
| `Flap_Mount_Small, Flap_Mount_Large` | Soportes del flap |
| `Servo_Mount, Servo_Cover` | Soporte del servo y su tapa |

## Informe

El informe completo está en tres idiomas:

| Idioma | Archivo |
|---|---|
| Inglés | [UAV_Flying_Wing_EN.pdf](report/UAV_Flying_Wing_EN.pdf) |
| Español | [UAV_Ala_Volante_ES.pdf](report/UAV_Ala_Volante_ES.pdf) |
| Chino | [UAV_Feiyi_ZH.pdf](report/UAV_Feiyi_ZH.pdf) |

## Cálculo de la sustentación en MATLAB

El anexo B del informe estima la sustentación del ala con la ecuación clásica

$$L = \tfrac{1}{2}\,\rho\,V^2\,S\,C_L$$

y la fórmula de ala finita de Prandtl, que corrige la pendiente del perfil según el alargamiento del ala:

$$a = \frac{a_0}{1 + \dfrac{a_0}{\pi\,AR}}$$

Con $a_0 = 2\pi$ /rad, $AR \approx 9{,}3$ y un ángulo de sustentación nula de −0,85°, la pendiente del ala sale de unos 5,2 /rad. A 12 m/s y 4° de ángulo de ataque, $C_L \approx 0{,}44$ y la sustentación es de unos 8,0 N (unos 810 g). Como aún no se conoce la masa real del avión, es la sustentación disponible, no una condición de vuelo. El modelo lineal solo vale hasta unos 8°.

![Sustentación frente a la velocidad para varios ángulos de ataque](docs/img/lift_vs_speed_es.png)

| Carpeta | Contenido |
|---|---|
| [matlab/es](matlab/es) | `Calculo_Sustentacion_Ala_Volante.mlx` y `sustentacion_simple.m` |
| [matlab/en](matlab/en) | `Lift_Calculation_Flying_Wing_EN.mlx` y `lift_simple_en.m` |
| [matlab/zh](matlab/zh) | `Lift_Calculation_Flying_Wing_ZH.mlx` y `lift_simple_zh.m` |

Los tres `.mlx` son live scripts con explicaciones y resultados guardados, y se abren en MATLAB (probados en R2026b). Los `.m` hacen el mismo cálculo como script normal, así que se pueden leer en GitHub o ejecutar en GNU Octave.

## Uso de IA

El diseño del avión, el modelo CAD y las medidas son trabajo mío. He usado Claude, el asistente de IA de Anthropic, para pulir la redacción del informe y de este README, y como ayuda para escribir el cálculo de sustentación en MATLAB. Por eso algunos commits tienen a Claude como coautor.

## Licencia

Este proyecto tiene licencia [CC BY-NC 4.0](LICENSE.md). Puedes compartir y adaptar el informe, el modelo CAD y el código, siempre que cites al autor y no los uses con fines comerciales. El material de terceros citado en el informe mantiene su propia licencia.

## Autor

Asier Álvarez González, estudiante de Ingeniería Mecatrónica en Mondragon Unibertsitatea.
