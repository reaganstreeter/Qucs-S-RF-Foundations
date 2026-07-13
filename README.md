# Qucs-S RF Foundations

RF circuit simulation exercises completed in [Qucs-S](https://github.com/ra3xdh/qucs_s), 
covering impedance matching, filter design, active device characterisation, and transmission line theory.

## Purpose

This work is part of a self-directed learning plan aimed at extending my RF component simulation skills previously 
learnt from my X-band CubeSat transverter thesis project by undertaking simulation-based RF circuit analysis using 
an open-source tool, in this case Qucs-S.

Each targets a key RF/microwave engineering design skill. For the matching network, bandpass filter, and quarter-wave transformer exercises, component values are derived from theory before simulation and then checked 
against the simulated result. For the transistor characterisation exercise, the derived RF performance parameters, i.e., stability factor, gain, noise figure, are calculated from the manufacturer's S-parameter and noise-parameter 
data and checked against Qucs-S's simulated output, rather than derived from first principles:

- **Impedance matching (L-match / C-match)** - designing L-match and C-match networks using S-parameter simulation to confirm the match at the design frequency
- **Chebyshev bandpass filter design** - practical filter synthesis for a real ISM-band application, characterised by S-parameters.
- **Active device (Mini-Circuits SAV-541+) S-parameter characterisation** - small-signal gain, noise figure, and stability analysis from a manufacturer S-parameter file.
- **Quarter-wave transformer** - classical transmission line matching theory, verified against closed-form impedance transformation.

## Repository structure

Qucs-S-RF-Foundations
- 01-lc-impedance-matching/
- 02-chebyshev-bandpass-filter/
- 03-atf54143-s-parameter-characterisation/
- 04-quarter-wave-transformer/

Each exercise folder is self-contained and includes:
- The Qucs-S schematic (`.sch`)
- A `results/` folder with the raw simulation dataset (`.dat`) and exported plots (`.png`)
- Its own `README.md` describing what was simulated, the theoretical analysis, and how the simulated result compares with the theory-based expectation

## Tools

Simulated in Qucs-S, using an ngspice backend for general circuit analysis (DC/AC/transient) and the 
built-in QucsatorRF backend for S-parameter, harmonic balance, and transmission line-based analysis.

## License

MIT - see [LICENSE](LICENSE).
