from __future__ import annotations

import argparse
import csv
import datetime as dt
import hashlib
import json
import os
import sys
from collections import defaultdict
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

PROJECT = Path(os.environ.get("TRNG_HOME", Path(__file__).resolve().parent.parent))
RESULTS = PROJECT / "results"
CHUNK = 1 << 24

# Fixed colour per category (validated palette; colour follows the category, never the rank)
CAT_COLOR = {"python_rng": "#257de0", "fpga_raw": "#f47230", "fpga_processed": "#00b894", "other": "#6a4ce2"}
CAT_ORDER = ["python_rng", "fpga_raw", "fpga_processed", "other"]
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"

STS_TESTS = ["Frequency", "BlockFrequency", "CumulativeSums", "Runs", "LongestRun", "Rank", "FFT",
             "NonOverlappingTemplate", "OverlappingTemplate", "Universal", "ApproximateEntropy",
             "RandomExcursions", "RandomExcursionsVariant", "Serial", "LinearComplexity"]


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while chunk := f.read(CHUNK):
            h.update(chunk)
    return h.hexdigest()


def load_runs(suite: str) -> list[dict]:
    runs = []
    for mpath in sorted((RESULTS / suite).glob("*/*/metadata.json")):
        meta = json.loads(mpath.read_text())
        if suite == "nist_sts" and not meta.get("run_completed"):
            continue
        if suite != "nist_sts" and "finished" not in meta:
            continue
        meta["_dir"] = mpath.parent
        runs.append(meta)
    return runs


def settings_key(r: dict) -> str:
    """Runs are only 'the same experiment' if input AND key settings match."""
    s = r["settings"]
    if r["suite"] == "nist_sts":
        k = (s["stream_length_n"], s["streams_m"], json.dumps(s["parameters"], sort_keys=True), s["implementation"])
    elif r["suite"] == "nist_90b":
        k = (s["bits_per_symbol"], s["mode"], s["estimate"], s["bitstring"], s["samples_assessed"])
    else:
        k = (tuple(s["batteries"]), s["nbits"])
    return repr(k)


def latest_per_input(runs: list[dict]) -> list[dict]:
    best = {}
    for r in runs:
        key = (r["input"].get("sha256"), settings_key(r))
        if key not in best or r["started"] > best[key]["started"]:
            best[key] = r
    return list(best.values())


def label_of(r: dict) -> str:
    return f"{r['input']['file_name']} [{r['input']['category']}]"


def style_axes(ax):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    for s in ("left", "bottom"):
        ax.spines[s].set_color(INK2)
    ax.tick_params(colors=INK2, labelsize=9)
    ax.grid(axis="x", color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)


# ---------------------------------------------------------------- NIST STS
def sts_rows(r: dict) -> list[dict]:
    with open(r["_dir"] / "sts_summary.csv") as f:
        return list(csv.DictReader(f))


LO = 0.8  


def fig_sts(runs, out: Path):
    runs = sorted(runs, key=lambda r: (CAT_ORDER.index(r["input"]["category"]), r["input"]["file_name"]))
    fig, ax = plt.subplots(figsize=(9, 0.45 * len(STS_TESTS) * max(1, len(runs)) + 1.5))
    h = 0.8 / len(runs)
    hatches, seen_cat, handles, names = ["", "//", "..", "xx", "\\\\"], {}, [], []
    for i, r in enumerate(runs):
        cat = r["input"]["category"]
        hatch = hatches[seen_cat.get(cat, 0) % len(hatches)]
        seen_cat[cat] = seen_cat.get(cat, 0) + 1
        worst, failed = {}, {}
        for row in sts_rows(r):
            if int(row["sequences"]) == 0:
                continue
            t = row["test"]
            worst[t] = min(worst.get(t, 1.0), float(row["proportion"]))
            failed[t] = failed.get(t, False) or row["proportion_ok"] == "False" or row["uniformity_ok"] == "False"
        rows = [(j + i * h, worst[t], failed[t]) for j, t in enumerate(STS_TESTS) if t in worst]
        color = CAT_COLOR[cat]
        ax.barh([y for y, _, _ in rows], [max(v, LO) - LO for _, v, _ in rows], left=LO, height=h * 0.9,
                color=color, edgecolor="white", linewidth=1, hatch=hatch)
        handles.append(plt.Rectangle((0, 0), 1, 1, facecolor=color, edgecolor="white", hatch=hatch))
        impl = "" if r["settings"]["implementation"] == "fast" else ", original NIST assess"
        names.append(f"{label_of(r)}  m={r['settings']['streams_m']}{impl}")
        thr = r["summary"]["proportion_min_for_m"]
        ax.vlines([thr], rows[0][0] - h / 2, rows[-1][0] + h / 2, colors=INK2, linestyles="dashed", linewidth=1)
        for y, v, bad in rows:
            txt = (f"{v:.3f}" if v >= LO else f"◄ {v:.3f}") + ("  FAIL" if bad else "")
            ax.text(max(v, LO) + 0.002, y, txt, va="center", fontsize=7,
                    color=INK if bad else INK2, fontweight="bold" if bad else "normal")
    ax.set_yticks([j + h * (len(runs) - 1) / 2 for j in range(len(STS_TESTS))], STS_TESTS)
    ax.invert_yaxis()
    ax.set_xlim(LO, 1.04)
    n = runs[0]["settings"]["stream_length_n"]
    ax.set_xlabel(f"Lowest proportion of passing sequences among the test's report rows "
                  f"(◄ = value below {LO})", color=INK2)
    ax.set_title(f"NIST SP 800-22, n = {n:,} bits per sequence: proportion of passing sequences\n"
                 "dashed = NIST minimum for the run's m sequences; FAIL = NIST criterion failed for at least one "
                 "row of that test\n(Random Excursion tests use fewer sequences and their own minimum)",
                 fontsize=9, color=INK, loc="left")
    style_axes(ax)
    ax.legend(handles, names, frameon=False, fontsize=8, labelcolor=INK,
              loc="upper center", bbox_to_anchor=(0.5, -0.08), ncol=1)
    fig.savefig(out, dpi=150, bbox_inches="tight")
    plt.close(fig)


# ---------------------------------------------------------------- SP 800-90B
def ea_value(r: dict) -> tuple[float | None, str]:
    res = r.get("results", {})
    tr = res.get("non_iid") or res.get("iid") or {}
    ov = tr.get("overall", {})
    h = ov.get("hAssessed")
    bps = r["settings"]["bits_per_symbol"]
    return (h / bps if h is not None else None), ("non_iid" if "non_iid" in res else "iid")


def fig_ea(runs, out: Path):
    runs = sorted(runs, key=lambda r: CAT_ORDER.index(r["input"]["category"]))
    labels = [f"{label_of(r)}  {r['settings']['bits_per_symbol']}-bit" for r in runs]
    vals = [ea_value(r)[0] or 0 for r in runs]
    fig, ax = plt.subplots(figsize=(8, 0.5 * len(runs) + 1.6))
    ax.barh(range(len(runs)), vals, height=0.6, color=[CAT_COLOR[r["input"]["category"]] for r in runs])
    for i, v in enumerate(vals):
        ax.text(v + 0.01, i, f"{v:.4f}", va="center", fontsize=8, color=INK)
    ax.set_yticks(range(len(runs)), labels, fontsize=8)
    ax.invert_yaxis()
    ax.set_xlim(0, 1.12)
    ax.set_xlabel("Assessed min-entropy per bit (1.0 = ideal)", color=INK2)
    # bar colour = category (named in each row label, so no legend box is needed)
    ax.set_title("SP 800-90B min-entropy estimate (estimate only, not a validation;\n"
                 "software-PRNG values are not entropy-source assessments)", fontsize=10, color=INK, loc="left")
    style_axes(ax)
    fig.savefig(out, dpi=150, bbox_inches="tight")
    plt.close(fig)


# ---------------------------------------------------------------- TestU01
def tu_rows(r: dict) -> list[dict]:
    p = r["_dir"] / "summary.csv"
    if not p.exists():
        return []
    with open(p) as f:
        return list(csv.DictReader(f))


def fig_tu(runs, out: Path):
    runs = sorted(runs, key=lambda r: CAT_ORDER.index(r["input"]["category"]))
    lines = []
    for r in runs:
        by_b = defaultdict(list)
        for row in tu_rows(r):
            by_b[row["battery"]].append(float(row["pvalue"]))
        for b, pv in sorted(by_b.items()):
            lines.append((f"{label_of(r)}  {b}", pv, CAT_COLOR[r["input"]["category"]]))
    fig, ax = plt.subplots(figsize=(8, 0.5 * len(lines) + 1.6))
    ax.axvspan(0, 0.001, color="#fde2e2")
    ax.axvspan(0.999, 1, color="#fde2e2")
    for i, (_, pv, color) in enumerate(lines):
        ax.scatter(pv, [i] * len(pv), s=36, color=color, edgecolors="white", linewidths=1, zorder=3)
        n_susp = sum(not (0.001 <= p <= 0.999) for p in pv)
        ax.text(1.02, i, f"{len(pv)} p-values, {n_susp} suspect", va="center", fontsize=8, color=INK2)
    ax.set_yticks(range(len(lines)), [l[0] for l in lines], fontsize=8)
    ax.invert_yaxis()
    ax.set_xlim(0, 1)
    ax.set_xlabel("p-value (shaded: suspect region p < 0.001 or p > 0.999)", color=INK2)
    ax.set_title("TestU01 p-values (should look evenly spread over [0, 1])", fontsize=10, color=INK, loc="left")
    style_axes(ax)
    fig.tight_layout()
    fig.savefig(out, dpi=150, bbox_inches="tight")
    plt.close(fig)


# ---------------------------------------------------------------- main
def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--all-runs", action="store_true", help="use every run, not only the latest per input file")
    ap.add_argument("--input", action="append", help="only include runs on this file (by SHA-256); repeatable")
    ap.add_argument("--no-figures", action="store_true")
    args = ap.parse_args()

    if args.input:
        wanted = set()
        for p in args.input:
            rp = Path(p).expanduser().resolve()
            if not rp.is_file():
                sys.exit(f"ERROR: input file not found: {rp}")
            wanted.add(sha256_file(rp))
    else:
        wanted = None
    suites = {}
    for s in ("nist_sts", "nist_90b", "testu01"):
        runs = load_runs(s)
        if wanted:
            runs = [r for r in runs if r["input"].get("sha256") in wanted]
        suites[s] = runs if args.all_runs else latest_per_input(runs)

    if not any(suites.values()):
        sys.exit("ERROR: no completed runs found under results/ - run run_sts.py / run_90b.py / run_testu01.py first")

    table = []
    for r in suites["nist_sts"]:
        s, st = r["summary"], r["settings"]
        table.append({"suite": "NIST SP 800-22", "category": r["input"]["category"], "file": r["input"]["file_name"],
                      "sha256": r["input"]["sha256"][:12], "settings": f"m={st['streams_m']} x n={st['stream_length_n']}, {st['implementation']}",
                      "result": f"{s['rows_proportion_ok']}/{s['report_rows']} rows pass proportion; "
                                f"uniformity {'not checked (m<55)' if not s['rows_uniformity_checked'] else str(s['rows_uniformity_failed']) + ' failed'}",
                      "run": str(r["_dir"].relative_to(PROJECT))})
    for r in suites["nist_90b"]:
        st = r["settings"]
        bps = st["bits_per_symbol"]
        for track in ("non_iid", "iid"):
            tr = r.get("results", {}).get(track)
            if tr is None:
                continue
            ov = tr.get("overall", {})
            h = ov.get("hAssessed")
            result = f"min-entropy {h / bps:.6f} per bit ({h:.6f} per sample)" if h is not None else "n/a"
            if track == "iid":
                checks = [("passedIidPermutationTests", "permutation"), ("passedChiSquareTests", "chi-square"),
                          ("passedLongestRepeatedSubstringTest", "LRS")]
                failed = [name for k, name in checks if ov.get(k) is False]
                result += "; IID tests: " + ("all passed" if not failed else "FAILED " + ", ".join(failed) +
                                             " (IID assumption rejected; use the non-IID estimate)")
            table.append({"suite": "SP 800-90B", "category": r["input"]["category"], "file": r["input"]["file_name"],
                          "sha256": r["input"]["sha256"][:12],
                          "settings": f"{track}, {bps} bit/sample, {st['samples_assessed']} samples, {st['estimate']}",
                          "result": result,
                          "run": str(r["_dir"].relative_to(PROJECT))})
    for r in suites["testu01"]:
        for b, s in r["summary"].items():
            table.append({"suite": f"TestU01 {b}", "category": r["input"]["category"], "file": r["input"]["file_name"],
                          "sha256": r["input"]["sha256"][:12], "settings": f"nbits={r['settings']['nbits']}",
                          "result": (f"{s['statistics'] - s['suspect']}/{s['statistics']} p-values in [0.001,0.999], "
                                     f"{s['clear_fail']} clear failures") if s.get("completed") else "did not complete",
                          "run": str(r["_dir"].relative_to(PROJECT))})
    table.sort(key=lambda x: (x["suite"], CAT_ORDER.index(x["category"]), x["file"]))

    ts = dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    rep_dir, fig_dir = RESULTS / "reports", RESULTS / "figures"
    rep_dir.mkdir(parents=True, exist_ok=True)
    fig_dir.mkdir(parents=True, exist_ok=True)
    csv_path, md_path = rep_dir / f"comparison_{ts}.csv", rep_dir / f"comparison_{ts}.md"
    with open(csv_path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(table[0].keys()))
        w.writeheader()
        w.writerows(table)

    figs = []
    if not args.no_figures:
        by_n = defaultdict(list)
        for r in suites["nist_sts"]:
            by_n[r["settings"]["stream_length_n"]].append(r)
        for n, runs in sorted(by_n.items()):
            figs.append(fig_dir / f"sts_proportions_n{n}_{ts}.png"); fig_sts(runs, figs[-1])
        if suites["nist_90b"]:
            figs.append(fig_dir / f"ea_min_entropy_{ts}.png"); fig_ea(suites["nist_90b"], figs[-1])
        if any(tu_rows(r) for r in suites["testu01"]):
            figs.append(fig_dir / f"testu01_pvalues_{ts}.png"); fig_tu(suites["testu01"], figs[-1])

    cols = ["suite", "category", "file", "sha256", "settings", "result"]
    now = dt.datetime.now().astimezone().isoformat(timespec="seconds")
    md = [f"# RNG comparison ({now})", "",
          "| " + " | ".join(cols) + " |", "|" + "---|" * len(cols)]
    md += ["| " + " | ".join(str(row[c]) for c in cols) + " |" for row in table]
    md += ["", "## Notes for interpretation", "",
           "- Passing statistical tests shows no *detected* deviation from randomness; it does not prove randomness or security.",
           "- NIST SP 800-22 needs >= 55 sequences for the P-value uniformity check; with fewer, results are indicative only.",
           "- SP 800-90B values are min-entropy *estimates* produced by NIST's tools. They are not an SP 800-90B validation, "
           "and they are only meaningful for raw (unconditioned) entropy-source samples. Values for software PRNG output "
           "are not entropy-source assessments.",
           "- With many statistics, about 0.2% of TestU01 p-values fall outside [0.001, 0.999] by chance; "
           "look for failures that repeat on fresh data.",
           "", "Figures:"] + [f"- {p.relative_to(PROJECT)}" for p in figs] + \
          ["", "Run folders (with metadata.json):"] + [f"- {d}" for d in dict.fromkeys(row["run"] for row in table)]
    md_path.write_text("\n".join(md) + "\n")

    for row in table:
        print(f"{row['suite']:<18} {row['category']:<15} {row['file']:<24} {row['settings']:<46} {row['result']}")
    print(f"\nReport : {md_path}\nCSV    : {csv_path}")
    for p in figs:
        print(f"Figure : {p}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
