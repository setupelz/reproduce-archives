# reproduce-archives

A monthly test of the replication archives for papers by Setu Pelz. For each archive in `archives.json`, GitHub Actions downloads the release, installs the pinned packages in a clean container, runs the code, and compares the tables it writes with the tables in the release. Figures are redrawn but not compared, because image files differ between systems.

| Archive | Paper | Compared |
| --- | --- | --- |
| [repl_2021_ruralfirms](https://github.com/setupelz/repl_2021_ruralfirms) | [Rural firms](https://setupelz.com/#publications) | Tables |

## Run it

The workflow runs on the first of each month. To run it by hand, open Actions, choose "Reproduce archives" and press "Run workflow".

## Add an archive

Add an entry to `archives.json`:

| Field | Meaning |
| --- | --- |
| `repo`, `ref` | Repository name and release tag |
| `image` | Docker image with the language version the archive needs |
| `makevars` | Compiler settings file inside the archive, used while packages install |
| `run` | Command that rebuilds the outputs |
| `compare` | Folder whose files must match the release |

## Results

Each run writes `status/<repo>.json` with the date of the last test, or the date it failed.
