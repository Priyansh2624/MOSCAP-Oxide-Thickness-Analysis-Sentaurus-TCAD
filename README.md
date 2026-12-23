# MOS capacitor C–V characterization with Sentaurus TCAD

**Priyansh Sarkar**

How does oxide thickness affect gate capacitance? This study compares four MOS capacitors formed by varying the oxidation time in Sentaurus Process. Sentaurus Device provides the small-signal analysis, and Sentaurus Visual displays the results.

## Oxide thickness across four structures

![Four Sentaurus cross-sections showing oxide thickness measurements for nodes 1, 3, 4 and 5](figures/oxide-thickness.png)

The measurement labels in the [original figure](figures/oxide-thickness.png) give the following approximate thicknesses after conversion from µm to nm. The panels use different axis scales, so the numbers are more useful than the apparent widths of the coloured bands.

| Process node | Position in figure | Oxide thickness |
|---|---|---:|
| n1 | Upper left | 1.96 nm |
| n3 | Upper right | 2.49 nm |
| n4 | Lower left | 2.90 nm |
| n5 | Lower right | 3.68 nm |

## Gate capacitance versus gate voltage

![Original Sentaurus Visual plot comparing four gate capacitance curves](figures/cv.png)

[View the full-resolution C–V plot](figures/cv.png)

The curves are easiest to distinguish at negative gate voltage, where holes accumulate near the surface of the p-type silicon. For fixed gate area, the oxide capacitance follows

$$C_{ox}=\frac{\varepsilon_{ox} A}{t_{ox}}.$$

A thicker oxide therefore reduces the accumulation capacitance. At positive gate bias the four curves converge near a low capacitance. The screenshot uses different run labels from the structure panels, so individual colours are left unassigned to thicknesses.

## Simulation settings

| Parameter | Value in the report decks |
|---|---|
| Silicon substrate | Boron, 10¹⁴ cm⁻³ |
| Oxidation | O₂ at 850 °C, variable duration |
| Gate | Aluminium |
| Gate sweep | −3 V to +3 V, body grounded |
| AC extraction | 1 MHz, 40 bias intervals |

The report mentions 300–400 K. The supplied files do not establish a temperature for each curve.

## Project files

- [Original report](report/MOSCAP.pdf) includes the process description, code and interpretation.
- [Simulation decks](decks/README.md) contains the code extracted from the report and setup notes.
- [Terminal data](data/README.md) describes the eight supplied PLT files.
- [Figures](figures/README.md) identifies the source pages for both original images.
