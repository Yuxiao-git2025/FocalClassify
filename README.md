# Focal Mechanism Classification in the Spherical Triangle

This repository compares two kinematic classifications of earthquake focal
mechanisms:

- the P/T/B-axis plunge classification of Zoback (1992);
- the horizontal-strain-rosette classification of Wan (2024).

Both methods describe the style of faulting from the orientation of the
double-couple source. They do not use the scalar seismic moment or the
magnitude of the tectonic stress.
<img width="900" height="600" alt="Fig3_Compare" src="https://github.com/user-attachments/assets/ebcf5769-7d9b-4d1e-ad2a-660297ff19aa" />
<img width="900" height="310" alt="Fig4_StrainRosette" src="https://github.com/user-attachments/assets/daed0551-5f5e-4ce3-85be-cf83f9d694b5" />

## Zoback (1992)

Zoback's classification uses the plunge angles of the pressure axis P, the
tension axis T, and the null axis B. Fixed thresholds separate normal
faulting, normal strike-slip, strike-slip, thrust strike-slip, and thrust
faulting. Any mechanism that does not satisfy one of these classes is
assigned to an unclassified category, U.

The method is simple and closely follows the traditional geological names
for fault types. Its main limitation is the relatively large U region around
the transitions between dip-slip and strike-slip mechanisms.

## Wan (2024)

Wan's classification uses the relative areal strain of the horizontal
strain rosette. The horizontal part of the moment tensor defines two
principal horizontal strains. Their sum is the areal strain As:

- normal faulting produces negative As;
- strike-slip faulting produces As close to zero;
- thrust faulting produces positive As.

The areal strain depends on the dip and rake of the fault, but not on its
strike. Wan divides the range of As into five classes: normal, normal
strike-slip, strike-slip, thrust strike-slip, and thrust. There is no U
class; every double-couple mechanism receives a label.

The horizontal strain rosette is a polar plot of the directional strain.
Positive lobes show relative extension, negative lobes show relative
contraction, and the sum of the two principal strains is As.

## Spherical Triangle

The P, T and B axes are mutually perpendicular. Their vertical components
therefore form a unit vector in the positive octant. Because the strike is
not represented, the style of a focal mechanism can be projected onto a
two-dimensional triangle.

The vertices of the triangle correspond to a vertical P axis (normal
faulting), a vertical T axis (thrust faulting), and a vertical B axis
(strike-slip faulting). The sides are curved because the figure is a
spherical triangle, not a straight ternary diagram. Kaverina et al. (1996)
provided the equal-area projection used here.

In this triangle:

- the Zoback class boundaries are curves of constant P, T or B plunge;
- the Wan class boundaries are level curves of As.

The Wan boundaries are symmetric about the centreline that exchanges P and
T. The Zoback classification is not symmetric in the same way because it
uses separate fixed thresholds for the three axes and keeps a U class.

## Unified Class Names

Both methods use the same abbreviations in this repository:

| Class | Meaning |
| --- | --- |
| NF | normal fault |
| NS | normal strike-slip |
| SS | strike-slip |
| TS | thrust strike-slip |
| TF | thrust fault |
| U | unclassified, Zoback only |

## References

- Amelung, F., King, G., 1997. Large-scale tectonic deformation inferred
  from small earthquakes. *Nature*, 386, 702-705.
  https://doi.org/10.1038/386702a0

- Kaverina, A.N., Lander, A.V., Prozorov, A.G., 1996. Global creepex
  distribution and its relation to earthquake-source geometry and tectonic
  origin. *Geophysical Journal International*, 125(1), 249-265.
  https://doi.org/10.1111/j.1365-246X.1996.tb06549.x

- Wan, Y.G., 2024. Focal mechanism classification based on areal strain of
  horizontal strain rosette of focal mechanism and characteristic analysis
  of overall focal mechanism of earthquake sequence. *Earth Science*,
  49(7), 2675-2684. https://doi.org/10.3799/dqkx.2022.245

- Zoback, M.L., 1992. First- and second-order patterns of stress in the
  lithosphere: the World Stress Map Project. *Journal of Geophysical
  Research: Solid Earth*, 97(B8), 11703-11728.
  https://doi.org/10.1029/92JB00132
