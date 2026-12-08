# Flying-wing UAV

Baccalaureate research project (Astileku Ikastola, Portugalete, 2025–2026) by Asier Álvarez González. It covers the design and partial 3D-printed manufacture of a tailless flying-wing UAV inspired by the B-2 Spirit.

[Leer en español](README.es.md)

[![Render of the flying wing (click to open the interactive 3D viewer)](docs/img/render.jpg)](https://a360.co/4tJ0Mno)

**[Open the interactive 3D model in the Autodesk viewer](https://a360.co/4tJ0Mno)** (no account needed)

## The aircraft

- Designed in Autodesk Fusion 360 after several design iterations.
- Wingspan 1.39 m (1.48 m with winglets), wing area about 0.21 m².
- Boeing Vertol V(1.95)3009-1.25 airfoil at the wingtips, with thicker sections towards the center to house the ducted fan.
- Brushless motor driving a ducted fan inside the wing, elevons, slotted flaps and blended winglets.
- Internal lattice structure to save material when printing the parts in PLA. Some of the parts were printed.

Longitudinal stability, the real mass of the aircraft and flight tests are left for future work.

## 3D model

[`design/flying_wing.stl`](design/flying_wing.stl) is the complete aircraft as a single mesh, in millimetres (1484 × 557 × 105 mm with the winglets). GitHub shows it in an interactive 3D viewer: open the file and drag to rotate it.

[`design/flying_wing_step.zip`](design/flying_wing_step.zip) contains the CAD model in STEP format (AP214), which opens in Fusion, SolidWorks, CATIA, FreeCAD and most other CAD programs. It has the 40 printed parts as separate, named components. Parts ending in `_R` are on the right wing and parts ending in `_L` on the left one. The motor, the propeller and the servos are not included.

| Part | Description |
|---|---|
| `Centre_Nose` | Nose of the centre body |
| `Centre_Body_Upper / Centre_Body_Lower` | Upper and lower halves of the centre body |
| `Centre_Tail` | Rear end of the centre body |
| `Wing_Inner, Wing_Mid, Wing_MidOuter, Wing_Outer` | Wing panels, from the root to the tip |
| `Wing_Joint_Rib` | Solid rib at the joint between two wing panels |
| `Winglet` | Blended winglet |
| `Winglet_Pin_1, _2` | Pins that join the winglet to the wing |
| `Elevon_1, _2, _3` | Elevon segments |
| `Flap` | Slotted flap |
| `Flap_Hinge_Arm_1, _2` | Flap hinge arms (1 is the closest to the centre) |
| `Flap_Mount_Small, Flap_Mount_Large` | Flap mounts |
| `Servo_Mount, Servo_Cover` | Servo mount and its cover |

## Report

The full report is available in three languages:

| Language | File |
|---|---|
| English | [UAV_Flying_Wing_EN.pdf](report/UAV_Flying_Wing_EN.pdf) |
| Spanish | [UAV_Ala_Volante_ES.pdf](report/UAV_Ala_Volante_ES.pdf) |
| Chinese | [UAV_Feiyi_ZH.pdf](report/UAV_Feiyi_ZH.pdf) |

## Lift calculation in MATLAB

Annex B of the report estimates the lift of the wing with the classic lift equation

$$L = \tfrac{1}{2}\,\rho\,V^2\,S\,C_L$$

and Prandtl's finite-wing formula, which corrects the airfoil slope for the wing's aspect ratio:

$$a = \frac{a_0}{1 + \dfrac{a_0}{\pi\,AR}}$$

With $a_0 = 2\pi$ /rad, $AR \approx 9.3$ and a zero-lift angle of −0.85°, the wing slope is about 5.2 /rad. At 12 m/s and 4° of angle of attack this gives $C_L \approx 0.44$ and a lift of about 8.0 N (roughly 810 g). The real mass of the aircraft is still unknown, so this is the lift available, not a flight condition. The linear model is only valid up to about 8°.

![Lift against flight speed for several angles of attack](docs/img/lift_vs_speed_en.png)

| Folder | Contents |
|---|---|
| [matlab/en](matlab/en) | `Lift_Calculation_Flying_Wing_EN.mlx` and `lift_simple_en.m` |
| [matlab/es](matlab/es) | `Calculo_Sustentacion_Ala_Volante.mlx` and `sustentacion_simple.m` |
| [matlab/zh](matlab/zh) | `Lift_Calculation_Flying_Wing_ZH.mlx` and `lift_simple_zh.m` |

The three `.mlx` files are live scripts with explanations and saved results, and they open in MATLAB (tested in R2026b). The `.m` files are the same calculation as plain scripts, so they can also be read on GitHub or run in GNU Octave.

## AI assistance

The aircraft design, the CAD model and the measurements are my own work. I used Claude, Anthropic's AI assistant, to polish the writing of the report and of this README, and to help me write the MATLAB lift calculation. That is why some commits list Claude as a co-author.

## License

This project is licensed under [CC BY-NC 4.0](LICENSE.md). You can share and adapt the report, the CAD model and the code, as long as you credit the author and do not use them for commercial purposes. Third-party material cited in the report keeps its own license.

## Author

Asier Álvarez González, now studying Mechatronics Engineering at Mondragon Unibertsitatea.
