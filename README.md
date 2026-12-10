# genulens

Generate weighted microlensing events with the Galactic model of Koshimoto,
Baba & Bennett (2021). The model was developed for bulge sightlines around
`|l| < 10°` and `|b| < 7°`. Python and the command-line simulator use the
same C++ simulation core.

## Simulate your first events

From this checkout, install the Python extension and its input tables.
Source builds require Git, a C++ compiler, CMake and GSL; set
`GSL_ROOT=/path/to/gsl` if GSL is not on the default path.

```bash
python -m pip install .
```

```python
import genulens
import numpy as np

config = genulens.Config(l=1.0, b=-3.9, n_simu=2000, seed=42)
result = genulens.simulate(config)
rows = result.to_numpy()
weights = rows[:, result.columns.index("wtj")]
timescale = rows[:, result.columns.index("t_E")]
print(np.average(timescale, weights=weights))  # event-weighted mean in days
```

Each row carries its Monte Carlo weight `wtj`. Use these weights when making
event histograms, computing quantiles or estimating population fractions.
For released wheels, a local CLI build and observation constraints, see the
[quick start](docs/quickstart.md).

## Choose a workflow

| Goal | Guide |
| --- | --- |
| Inspect event columns or condition the simulation on measurements | [Python API](docs/python_api.md) |
| Predict source magnitudes, colours and radii | [Source population](docs/source_forward.md) · [Extinction](docs/extinction.md) |
| Compute optical depth and event rates | [Rate maps](docs/rate_maps.md) |
| Explore worked examples | [Python notebook](examples/python_binding.ipynb) · [CLI notebook](examples/cli_examples.ipynb) |

The [documentation index](docs/README.md) also covers isochrone systematics,
architecture and releases. The original command-line reference is in
[Usage.pdf](Usage.pdf).

## Citation

Please cite [Koshimoto, Baba & Bennett (2021)](https://ui.adsabs.harvard.edu/abs/2021ApJ...917...78K/abstract) and
[Koshimoto & Ranc (2021), Zenodo.4784948](http://doi.org/10.5281/zenodo.4784948)
if you use this code in your research.

A separate star simulator, [`genstars`](https://github.com/nkoshimoto/genstars),
is also available.

The copyright of the included supplementary code `option.cpp` belongs to
Ian A. Bond and Takahiro Sumi.

## License

genulens is licensed under the [GNU GPL v3.0 only](LICENSE). Bundled
third-party licenses are in [third_party_licenses](third_party_licenses).

## Maintainer

Current maintenance and operations are handled by [Kansuke Nunota](https://github.com/NunotaKansuke).

For inquiries, contact [nunota@iral.ess.sci.osaka-u.ac.jp](mailto:nunota@iral.ess.sci.osaka-u.ac.jp).

## Release History

- v2.0.0 alpha 4: deterministic source-CMD IMF quadrature and corrected
  isochrone mass support across discontinuous evolutionary phases.
- v2.0.0 alpha 3: Python API for bundled preprocessing helper tables
  (since replaced by private helper executables).
- v2.0.0 alpha: PyPI package, refactored C++ core, direct Python API,
  source-forward isochrone support, extinction-map support, custom Python
  likelihoods, and rate-summary APIs.
- v1.2, June-July 2022: importance sampling, NSD component, updated Galactic
  Center position, revised usage documentation, and related `genstars` release.
- v1.1, June 2021: switched to the GSL random number generator.
- v1.0, May 2021: initial public release.
