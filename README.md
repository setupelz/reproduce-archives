# reproduce-archives

A monthly test of my replication archives. For each archive in `archives.json`, GitHub Actions downloads the release, installs its packages in a clean container, deletes the released tables, runs the code, and compares the tables it writes with the released ones.

| Archive | Paper or report | Last test |
| --- | --- | --- |
| [repl_2020_accesstiers](https://github.com/setupelz/repl_2020_accesstiers) | [Measuring and explaining household access to electrical energy services: Evidence from rural northern India](https://doi.org/10.1016/j.enpol.2020.111782) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2020_accesstiers.json) |
| [repl_2020_nepalsupply](https://github.com/setupelz/repl_2020_nepalsupply) (on my computer) | [Disaggregated household energy supply measurement to support equitable municipal energy planning in rural Nepal](https://doi.org/10.1016/j.esd.2020.08.010) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2020_nepalsupply.json) |
| [repl_2021_globalaf](https://github.com/setupelz/repl_2021_globalaf) | [Application of an alternative framework for measuring progress towards SDG 7.1](https://doi.org/10.1088/1748-9326/ac16a1) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2021_globalaf.json) |
| [repl_2021_ruralfirms](https://github.com/setupelz/repl_2021_ruralfirms) | [Electrification and productive use among micro- and small-enterprises in rural North India](https://doi.org/10.1016/j.enpol.2021.112401) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2021_ruralfirms.json) |
| [repl_2021_scstaccess](https://github.com/setupelz/repl_2021_scstaccess) | [Energy access for marginalized communities: Evidence from rural North India, 2015–2018](https://doi.org/10.1016/j.worlddev.2020.105204) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2021_scstaccess.json) |
| [repl_2022_biharconstraints](https://github.com/setupelz/repl_2022_biharconstraints) | [Supply preferences and productive electricity use constraints among micro and small enterprises in Bihar, India](https://doi.org/10.1016/j.esd.2022.01.004) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2022_biharconstraints.json) |
| [repl_2022_eeepaccess](https://github.com/setupelz/repl_2022_eeepaccess) (Fig. 1 only) | [Conceptual and Institutional Prerequisites for Guiding Equitable Progress Towards Universal Rural Electrification](https://doi.org/10.5547/2160-5890.11.1.spel) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2022_eeepaccess.json) |
| [repl_2022_fairmitigation](https://github.com/setupelz/repl_2022_fairmitigation) (regional shares only) | [Fairness considerations in global mitigation investments](https://doi.org/10.1126/science.adf0067) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2022_fairmitigation.json) |
| [repl_2023_carbondebt](https://github.com/setupelz/repl_2023_carbondebt) (SI Table S1 only) | [Using net-zero carbon debt to track climate overshoot responsibility](https://doi.org/10.1073/pnas.2409316122) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_carbondebt.json) |
| [repl_2023_ethaccessdid](https://github.com/setupelz/repl_2023_ethaccessdid) | [Short-run effects of grid electricity access on rural non-farm entrepreneurship and employment in Ethiopia and Nigeria](https://doi.org/10.1016/j.wdp.2022.100473) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_ethaccessdid.json) |
| [repl_2023_euequity](https://github.com/setupelz/repl_2023_euequity) | [Evaluating equity in European climate change mitigation pathways for the EU Scientific Advisory Board on Climate Change](https://doi.org/10.5281/zenodo.7949883) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_euequity.json) |
| [repl_2023_peoplesun](https://github.com/setupelz/repl_2023_peoplesun) | [Electricity supply quality and use among rural and peri-urban households and small firms in Nigeria](https://doi.org/10.1038/s41597-023-02185-0) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2023_peoplesun.json) |
| [repl_2024_coaljharkhand](https://github.com/setupelz/repl_2024_coaljharkhand) | [The spatial and economic footprint of the coal industry on rural livelihoods in Jharkhand, India](https://doi.org/10.1016/j.enpol.2023.113973) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2024_coaljharkhand.json) |
| [repl_2024_entrypoints](https://github.com/setupelz/repl_2024_entrypoints) | [Entry points for assessing 'fair shares' in national mitigation contributions](https://doi.org/10.1088/1748-9326/ada45f) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2024_entrypoints.json) |
| [repl_2026_faircoop](https://github.com/setupelz/repl_2026_faircoop) | [Equitable cooperation deepens the solution space for high ambition pathways](https://doi.org/10.1088/1748-9326/aea34d) | ![last reproduced](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/setupelz/reproduce-archives/main/status/repl_2026_faircoop.json) |

## What counts as reproduced

- Every table and every CSV of figure values must be written again by the run. A missing file fails the test.
- Text must match exactly. Numbers may differ by one part in a million, because systems round the last digits differently.
- Figures are redrawn but not compared, because image files differ between systems.
- `repl_2023_ethaccessdid`: the bootstrap standard errors and confidence intervals in the figure CSVs are not compared. Their random draws differ between Linux and macOS, even with the same seed. The point estimates are compared.
- Three archives are tested in part:
  - `repl_2022_eeepaccess`: Fig. 1 only. The other steps need one file that has to be downloaded by hand and one whose host refuses automatic downloads.
  - `repl_2022_fairmitigation`: the table of regional shares, the only result compared with a stored copy. The column names differ between the two, so only the values are compared. The archive does not pin its packages; the test uses the versions of the container's date.
  - `repl_2023_carbondebt`: SI Table S1 and the other numbers in SI section 7. The main figures need the AR6 scenario database, which requires registration.
- Two files are not rebuilt: the household counts in `repl_2023_ethaccessdid`, which need survey files that require registration, and the fixed list of regions in `repl_2024_entrypoints`.

## When a data host is down

Five archives download survey data from Harvard Dataverse: `repl_2020_accesstiers`, `repl_2021_globalaf`, `repl_2021_scstaccess`, `repl_2022_biharconstraints` and `repl_2024_coaljharkhand`. If Dataverse does not serve the data, the archive is not tested that month and keeps its last result; the run shows a warning. Dataverse was down when I added these five (24 December 2026). They passed the same test in the same container on my computer that day, with copies of the data downloaded earlier.

## Tested on my computer

The household survey of `repl_2020_nepalsupply` cannot be shared publicly, so its test runs on my computer each month (R 4.2.3 on macOS) and only the date of the last pass or failure is published here. One table is not compared: `table5_clustered_population_clipped_method_note.tex`, a check that is not in the paper. Clipping leaves one cluster as a sliver of almost no area on the municipal boundary, and rounding decides whether it counts 8 people.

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
| `data_url` | Optional: a file the archive downloads; if its host does not serve it, the archive is not tested |
| `skip_renv` | Optional: `true` if the test does not use the archive's `renv.lock` |
| `makevars` | Optional: compiler settings file inside the archive, used while packages install |
| `not_run` | Optional: files the run cannot rebuild |
| `simulated` | Optional: CSV columns with bootstrap results, not compared |

## Results

Each run writes `status/<repo>.json` with the date of the last test, or the date it failed. An archive whose data host has been down since it was added shows "not yet, data host down".
