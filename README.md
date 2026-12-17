# Selekt Mastering Report Q4 2026 — Aggregate Pack

Open aggregate data from **The Selekt Mastering Report, Q4 2026**, published by [Selekt Audio](https://selektaudio.com).

**Canonical report:** https://selektaudio.com/reports/mastering-report-q4-2026

This repository is a mirror of the dataset download from the canonical report page. The report page is the source of record; if anything here and the report disagree, the report wins.

## What this is

Aggregate statistics from 2,267 qualifying free-mastering runs by 1,538 contributor records (1,469 guests and 69 accounts) on Selekt Audio, October 1 – December 15, 2026 (Eastern). Permission was checked both when the data was collected and when it was pulled for publication.

Headline findings:

- Median incoming headroom was **0.05 dB** — half of all mixes arrived essentially at the ceiling.
- **55–60%** of inputs arrived within 0.3 dB of full scale or above.
- Inputs in the −16 to −12 LUFS range rose from **38.6%** before mastering to **89.1%** after.
- Median paired loudness change was **−0.67 LU** (contributor-weighted median −0.71 LU): the typical master came out slightly quieter and cleaner, not louder.

The pack contains the one-way distributions, two-way cross-tabs, and three-way tables behind the report (479 tables in total), plus a data dictionary, the cohort definition, and methods notes. Counts published as ranges are privacy bands; small cells are suppressed or banded, and a withheld entry can represent zero. This is aggregates only — there is no row-level data.

## How to read it

- **LUFS** is integrated loudness; **LU change** is the paired difference between a track's input and its master.
- **Headroom** and **true peak** are digital measurements taken before encoding and playback adjustment. They describe the file, not audible clipping.
- **Profile** and **destination** are settings the user applied in the mastering tool (for example, the Pop profile or the Apple Music destination). They do not identify a track's genre or verify where it was uploaded.

## License and citation

Released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it freely, including commercially — when you cite or reuse this data, credit Selekt Audio and include the canonical report link: https://selektaudio.com/reports/mastering-report-q4-2026

> [Selekt Audio](https://selektaudio.com) (2026). The Selekt Mastering Report, Q4 2026. selektaudio.com. https://selektaudio.com/reports/mastering-report-q4-2026

BibTeX:

```bibtex
@misc{selekt_mastering_report_q4_2026,
  author       = {Selekt Audio},
  title        = {The Selekt Mastering Report, Q4 2026},
  year         = {2026},
  howpublished = {Selekt Audio},
  url          = {https://selektaudio.com/reports/mastering-report-q4-2026}
}
```
