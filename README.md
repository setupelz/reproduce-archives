# reproduce-archives

A monthly test of my replication archives. For each archive in `archives.json`, GitHub Actions downloads the release, installs the pinned packages in a clean container, deletes the released tables, runs the code, and compares the tables it writes with the released ones.

| Archive | Paper or report | Last test |
| --- | --- | --- |
| [repl_2021_ruralfirms](https://github.com/setupelz/repl_2021_ruralfirms) | [Electrification and productive use among micro- and small-enterprises in rural North India](https://doi.org/10.1016/j.enpol.2021.112401) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2021_ruralfirms.json) |
| [repl_2023_ethaccessdid](https://github.com/setupelz/repl_2023_ethaccessdid) | [Short-run effects of grid electricity access on rural non-farm entrepreneurship and employment in Ethiopia and Nigeria](https://doi.org/10.1016/j.wdp.2022.100473) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_ethaccessdid.json) |
| [repl_2023_euequity](https://github.com/setupelz/repl_2023_euequity) | [Evaluating equity in European climate change mitigation pathways for the EU Scientific Advisory Board on Climate Change](https://doi.org/10.5281/zenodo.7949883) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_euequity.json) |
| [repl_2023_peoplesun](https://github.com/setupelz/repl_2023_peoplesun) | [Electricity supply quality and use among rural and peri-urban households and small firms in Nigeria](https://doi.org/10.1038/s41597-023-02185-0) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_peoplesun.json) |
| [repl_2024_entrypoints](https://github.com/setupelz/repl_2024_entrypoints) | [Entry points for assessing 'fair shares' in national mitigation contributions](https://doi.org/10.1088/1748-9326/ada45f) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2024_entrypoints.json) |
| [repl_2026_faircoop](https://github.com/setupelz/repl_2026_faircoop) | [Equitable cooperation deepens the solution space for high ambition pathways](https://doi.org/10.1088/1748-9326/aea34d) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2026_faircoop.json) |

## What counts as reproduced

- Every table and every CSV of figure values must be written again by the run. A missing file fails the test.
- Text must match exactly. Numbers may differ by one part in a million, because systems round the last digits differently.
- Figures are redrawn but not compared, because image files differ between systems.
- `repl_2023_ethaccessdid`: the bootstrap standard errors and confidence intervals in the figure CSVs are not compared. Their random draws differ between Linux and macOS, even with the same seed. The point estimates are compared.
- Two files are not rebuilt: the household counts in `repl_2023_ethaccessdid`, which need survey files that require registration, and the fixed list of regions in `repl_2024_entrypoints`.

## Archives not tested here

| Archive | Reason |
| --- | --- |
| [repl_2020_accesstiers](https://github.com/setupelz/repl_2020_accesstiers), [repl_2021_globalaf](https://github.com/setupelz/repl_2021_globalaf), [repl_2021_scstaccess](https://github.com/setupelz/repl_2021_scstaccess), [repl_2022_biharconstraints](https://github.com/setupelz/repl_2022_biharconstraints), [repl_2024_coaljharkhand](https://github.com/setupelz/repl_2024_coaljharkhand) | Not tested yet. They download data from Harvard Dataverse, which was unavailable when I added the others (23 December 2026) |
| [repl_2022_eeepaccess](https://github.com/setupelz/repl_2022_eeepaccess) | One of its data sources refuses downloads from GitHub's machines |
| [repl_2020_nepalsupply](https://github.com/setupelz/repl_2020_nepalsupply) | The household survey cannot be shared publicly |
| [repl_2023_carbondebt](https://github.com/setupelz/repl_2023_carbondebt) | Needs scenario data that requires registration |
| [repl_2022_fairmitigation](https://github.com/setupelz/repl_2022_fairmitigation) | No pinned packages or stored tables yet |

## Run it

The workflow runs on the first of each month. To run it by hand, open Actions, choose "Reproduce archives" and press "Run workflow". You can name single archives there.

## Add an archive

Add an entry to `archives.json`. All archives run in the `rocker/geospatial:4.2.3` container.

| Field | Meaning |
| --- | --- |
| `repo`, `ref` | Repository name and release tag |
| `run` | Command that rebuilds the outputs |
| `compare` | Folders whose `.tex`, `.csv` and `.txt` files must match the release |
| `setup` | Optional: command that installs what the archive needs besides R packages |
| `makevars` | Optional: compiler settings file inside the archive, used while packages install |
| `not_run` | Optional: files the run cannot rebuild |
| `simulated` | Optional: CSV columns with bootstrap results, not compared |

## Results

Each run writes `status/<repo>.json` with the date of the last test, or the date it failed.
