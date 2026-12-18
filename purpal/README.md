# purpal

An eight-colour palette led by a soft purple, in rainbow order, with ggplot2 scales.

| Slot | Colour | Hex |
|---|---|---|
| 1 | purple | `#615190` |
| 2 | blue | `#6892d8` |
| 3 | teal | `#118f83` |
| 4 | green | `#376317` |
| 5 | gold | `#a89133` |
| 6 | orange | `#80421a` |
| 7 | rose | `#d47880` |
| 8 | plum | `#843558` |

## Install

```r
remotes::install_github("sowasser/useful-R-scripts", subdir = "purpal")
```

## Use

```r
library(ggplot2)
library(purpal)

ggplot(mpg, aes(class, fill = drv)) +
  geom_bar() +
  scale_fill_purpal()

purpal(3)        # first three colours
purpal_colours   # all eight, named
```

## Colour-vision deficiency

- Neighbouring colours stay distinct under simulated protanopia and
  deuteranopia (worst pair: blue and teal, OKLab Delta E 12.2; 8 is the usual
  target). Lightness alternates along the palette to achieve this.
- The first three colours are distinct from each other in every pairing.
- Every colour has at least 3:1 contrast against white.

**Use the colours in order.** Stacked bars and lines can use all eight, since
only neighbouring colours touch. Scatter plots and maps, where any two colours
can sit side by side, should use three colours at most; use facets or direct
labels for more groups. `purpal()` stops rather than recycling colours when
asked for more than eight.

To check a figure yourself, `colorspace::deutan()`, `protan()` and `tritan()`
simulate the three deficiencies.
