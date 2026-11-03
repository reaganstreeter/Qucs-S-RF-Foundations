Each exercise folder is self-contained and includes:
- The Qucs-S schematic (`.sch`)
- A `Results/` folder with the raw simulation dataset (`.dat`) and exported plots (`.png`)
- Its own `README.md` describing what was simulated, the theoretical analysis, and how the simulated result compares with the theory-based expectation

## Quarter-Wave Transformer Simulation

## Purpose

A transmission line only delivers all incident power to a load when the impedance of the load and of the line's characteristic impedance are equal. Any mismatch between these two parameters, in this case a 100 Ohm load on a 50 Ohm system, will result in the reflection of a fraction of the signal's power back toward the source. The quarter-wave transformer is the most simple method of creating a matching network that corrects this mismatch phenomenon. The quarter-wave transformer consists of a section of transmission line deliberately being designed with a different characteristic impedance, one quarter-wavelength long at the design frequency, such that the mismatched load appears as exactly Z_0 when viewed from the source. 

The purpose of this exercise is to design, simulate, and verify a single-section quarter-wave transformer matching a 100 ohm load to a 50 Ohm system at 2.4 GHz (corresponding to the ISM band of the RF spectrum), checking that the simulated frequency response aligns with analytical transmission-line theory, including the transformer's characteristic narrowband bandwidth limit. The circuit being simulated consists of a transmission line with characteristic impedance Z0 connected to a quarter wave transformer of impedance Z1 which then feeds the load with impedance ZL.

## Theory

**Input Impedance of a Terminated Transmission Line**
A lossless transmission line with a characterstic impedance Z1, length l, terminated in a load ZL presents a combined input impedance of:

Zin(θ) = Z1 · (ZL + jZ1·tan(θ)) / (Z1 + jZL·tan(θ))

Where θ = βl is the electrical length (radians of phase accumulated across the transmission line)

Since β = 2π/λ and we set the physical length of the transmission line to be l = λ/4, the electrical length, θ, becomes θ = (2π/λ)(λ/4) = π/2. At θ = π/2, tan(θ) --> ∞ and so the expression for Zin(θ = π/2) becomes Zin = Z1^2/ZL. Setting Zin = Z0 and solving for Z1 gives:

Z1 = √(Z0 · ZL)

This is the primary design equation for a quarter-wave transformer. It states that the impedance of the quarter-wave transformer required for matching is given by the square root of the product of Z0, the impedance of the source system (e.g., source generator + feed line) driving the circuit, and ZL, the impedance of the load being matched. The purpose of Z1 is to transform ZL into an apparent impedance of Z0 at the design frequency. 

**Frequency Selectivity of the Quarter-Wave Transformer**
The frequency dependence of the impedance matching between Z0 and ZL via Z1, and consequently the level of reflection, can be seen by substituting the equation previously specified for Zin(θ) into the equation for the reflection coefficient based on Zin and Z0:

Γ = (Zin - Z0)/(Zin + Z0)

The substitution yields:

Γ(θ) = [Z1(ZL − Z0) + j·tan(θ)·(Z1² − Z0·ZL)] / [Z1(ZL + Z0) + j·tan(θ)·(Z1² + Z0·ZL)]

Since Z1^2 = Z0·ZL, the imaginary term in the numerator cancels, yielding:

Γ(θ) = (ZL − Z0) / [(ZL + Z0) + j·(2·Z0·ZL/Z1)·tan(θ)]

When θ = π/2 (corresponding to a quarter wavelength), the tan(θ) term tends to infinity and consequently Γ tends to 0, i.e., no reflection and a perfect transfer of power, while at θ = 0, Γ tends to Γ = (ZL - Z0)/(ZL + Z0), i.e., the reflection coefficient value if the quarter-wave transformer was not present.

**Bandwidth of the Quarter-Wave Transformer**
Presenting the above Γ(θ) equation in magnitude form allows for the analysis of the bandwidth of the quarter-wave transformer for which, in terms of the reflection ceofficient achieved for the system, adequate performance is retained. The magnitude of the reflection coefficient is given by:

|Γ(θ)|² = (ZL − Z0)²cos²(θ)/[4·Z0·ZL + (ZL − Z0)²cos²(θ)]

For a maximum tolerable reflection coefficient, |Γ(θmax)|= Γmax the above equation can be solved to yield:

cos(θmax) = [Γm/√(1 − Γm²)] · [2√(Z0·ZL)/|ZL − Z0|]

Due to symmetry about θ = π/2, the band edges sit at θmax and π - θmax.

Since the physical length of the quarter-wave transformer is fixed, and since λ0 is the designated design wavelength, as f0 is the design frequency, then:

l = λ0/4 and λ0 = vp/f0 so that l = vp/4f0

And since θ = βl = 2πl/λ 

Then θ(f) = (2π/λ)(vp/4f0) = πf/2f0

The ratio of the cut-off frequencies, f1 and f2, to the design frequency is given by:

f1/f0 = 2θmax/π

f2/f0 = 2 − 2θmax/π

and Δf/f0 = (f2 - f1)/f0 = 2 − (4/π)θmax

**Design Parameters**
The following design parameters will be used in the schematic and model:

| Parameter| Value |
|:---:|:---:|
| Z0 (source/reference) | 50 Ω |
| ZL (load) | 100 Ω |
| f0 (design frequency) | 2.4 GHz |
| Z1 = √(Z0·ZL) | 70.71 Ω |
| λ0 = vp/f0 (for an ideal TEM wave, vp = c) | 124.91 mm |
| l = λ0/4 | 31.23 mm|
| Frequency sweep | 1.2 to 3.6 GHz |

**Theoretical Predictions**
The following theoretical predictions are made based on the previously established theory:

| Metric | Predicted Value |
|:---:|:---:|
| Zin at f0 | 50 Ω exactly --> Γ = 0, S11 tends to −∞ dB (this is an ideal which is bounded in practice by numerical precision) |
| Bandwidth for Γmax = 0.1 (−20 dB) | θm = 73.5°, Δf/f0 = 36.7% --> matching holds required performance from f1 = 1.96 to f2 = 2.84 GHz, i.e., Δf = 0.88 GHz |
| Bandwidth for Γmax = 0.316 (−10 dB)| θmax = 19.5°, Δf/f0 = 156.7% --> matching holds required performance from f1 = 0.52 GHz to f2 = 4.28 GHz, i.e., Δf = 3.76 GHz |

The −10 dB figure is included for completeness as the unmatched reflection coefficient at θ = 0 is equal to 0.333 (−9.5 dB), so the -10 dB requirements shows that almost the entire swept band trivially satisfies a −10 dB spec regardless of what the transformer does. The −20 dB bandwidth is the more relevant metric used in the comparison below, since it actually discriminates matched from unmatched behaviour.

## The Schematic and What is Being Modelled

![Quarter-wave transformer schematic](./schematic.png)

 
**Topology**
`Port1 (Z0 = 50 Ω reference)` → `ideal TLIN (Z = 70.71 Ω, l = 31.23 mm)` → `R_L (100 Ω to ground)`
 
A single 50 Ω port terminates the line, with the load realised as an explicit resistor to ground rather than a second port set to 100 Ω. This has been done deliberately as setting Port2's reference impedance equal to ZL would make S11 trivially zero as an artefact of the port definition, regardless of whether the transformer line is doing anything. Using a real resistor and a single reference impedance forces the match to be something the circuit produces, not something the simulator assumes.
 
**Simulation Type**
S-parameter (SP) sweep, frequency range 1.2–3.6 GHz (0.5·f0 to 1.5·f0), fine enough resolution to resolve the notch shape clearly around f0.
 
**Inputs Set on the Schematic**
- TLIN characteristic impedance Z = 70.71 Ω
- TLIN physical length l = 31.23 mm (ideal lossless line, vp = c)
- Load resistor R = 100 Ω
- Port1 reference impedance = 50 Ω
- Frequency sweep: 1.2–3.6 GHz (0.5-4.3 GHz for S11 vs frequency plot)

**Outputs Recorded** c
Complex S11 across the swept frequency array — the sole measured quantity, from which |S11| (dB), Γ, input impedance, and VSWR are all derived for the plots below.

## Results

- `results/qwt_s11_sweep.dat` — raw S11 sweep data
- `results/s11_vs_freq.png` — |S11| (dB) vs frequency, showing the return-loss notch at f0
- `results/smith_chart.png` — Smith chart trace of S11 across the sweep, showing the impedance locus passing through the centre (perfect match) at f0
- `results/vswr_vs_freq.png` — VSWR vs frequency, showing that VSWR reaches 1 at f0

| Quantity | Simulated value |
|---|---|
| Frequency of minimum S11 | 2.4 GHz |
| S11 at that frequency (dB) | -103 dB |
| −20 dB band edges f1, f2 | 1.96 GHz, 2.84 GHz |
| −20 dB fractional bandwidth | 0.88 GHz, i.e., 36.7% |


# Comparison of Simulated Result with Theoretical Expectation

| Metric | Theoretical | Simulated | Agreement |
|---|---|---|---|
| Matched frequency | 2.400 GHz | 2.400 GHz | 100% |
| S11 at f0 | −∞ dB (ideal) | -103 dB  (5.01 x 10^(-11)) | Effectively 100% |
| −20 dB lower band edge (f1) | 1.96 GHz | 1.96 GHz | 100% |
| −20 dB upper band edge (f2) | 2.84 GHz | 2.84 GHz | 100% |
| −20 dB fractional bandwidth | 36.7% | 36.7% | 100% |

As we see from the table above, there is effectively perfect agreement between the results predicted by analytical theory and those obtained from the simulation run using the schematic created in Qucs-S. The one discrepancy identified for the magnitude of S11 at the design frequency is attrituable to the discretisation of the swept frequency  rather than any physical effect not accounted for by the theoretical analysis.

## AI Collaboration

This project was developed with assistance from Claude Sonnet 5 (Anthropic) as an AI collaborator. AI assistance was used for the following categories of work:

- Theory reviewed and verified independently.

All design decisions, project architecture, and technical direction are my own.
All schematics and simulation has been reviewed, tested, and is understood by me. This project is governed by my AI Collaboration Policy which can be found on my GitHub profile.