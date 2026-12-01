"""Rename CardDemo's CICS resources to the MAR* scheme required on the ZSYS shared system.

Usage: python3 -I marify.py <carddemo/app dir> <output dir>
"""
import re
import sys
from pathlib import Path

SRC = Path(sys.argv[1])
OUT = Path(sys.argv[2])

# 4-char codes shared by each program / mapset pair
CODES = {
    "SGN00": "SGN0", "MEN01": "MEN1", "ADM01": "ADM1", "ACTUP": "ACTU",
    "ACTVW": "ACTV", "BIL00": "BIL0", "CRDLI": "CRDL", "CRDSL": "CRDS",
    "CRDUP": "CRDU", "RPT00": "RPT0", "TRN00": "TRN0", "TRN01": "TRN1",
    "TRN02": "TRN2", "USR00": "USR0", "USR01": "USR1", "USR02": "USR2",
    "USR03": "USR3",
}
PROGRAMS = {f"CO{k}C": f"MAR{v}C" for k, v in CODES.items()}
PROGRAMS["COCRDSEC"] = "MARCRDXC"          # developer program, no source in repo
MAPSETS = {f"CO{k}": f"MAR{v}" for k, v in CODES.items()}
TRANSACTIONS = {
    "CC00": "MARS", "CM00": "MARM", "CA00": "MARA", "CAVW": "MARV",
    "CAUP": "MARU", "CCLI": "MARL", "CCDL": "MARD", "CCUP": "MARE",
    "CB00": "MARB", "CR00": "MARR", "CT00": "MARX", "CT01": "MARY",
    "CT02": "MARZ", "CU00": "MAR5", "CU01": "MAR6", "CU02": "MAR7",
    "CU03": "MAR8", "CDV1": "MAR9",
}
FILES = {
    "ACCTDAT": "MARACCT", "CARDDAT": "MARCARD", "CARDAIX": "MARCAIX",
    "CCXREF": "MARXREF", "CUSTDAT": "MARCUST", "CXACAIX": "MARXAIX",
    "TRANSACT": "MARTRAN", "USRSEC": "MARUSEC",
}
LIBRARIES = {"CARDDLIB": "MARCDLIB", "COM2DOLL": "MARC2DOL"}
TDQUEUES = {"JOBS": "MARJ"}

ALL = {**PROGRAMS, **MAPSETS, **TRANSACTIONS, **FILES, **LIBRARIES, **TDQUEUES}
for old, new in ALL.items():
    assert new.startswith("MAR") and len(new) <= 8, (old, new)
assert len(set(ALL.values())) == len(ALL), "duplicate new names"
assert not {"MAR1", "MAR2", "MAR3", "MAR4"} & set(TRANSACTIONS.values())

changes = []


def literal_sub(text, fname):
    """Replace 'OLD   ' quoted literals, keeping the literal's total length."""
    def repl(m):
        q, name, pad = m.group(1), m.group(2), m.group(3)
        if name not in ALL:
            return m.group(0)
        new = ALL[name]
        width = len(name) + len(pad)
        if len(new) > width:
            raise SystemExit(f"{fname}: '{name}' -> '{new}' does not fit in {width}")
        changes.append((fname, name, new))
        return f"{q}{new.ljust(width)}{q}"
    return re.sub(r"(['\"])([A-Z0-9]{4,8})( *)\1", repl, text)


def convert_cobol(path, out_dir):
    text = path.read_text(encoding="latin-1")
    text = literal_sub(text, path.name)
    text = re.sub(r"(PROGRAM-ID\.\s+)([A-Z0-9]+)",
                  lambda m: m.group(1) + PROGRAMS.get(m.group(2), m.group(2)), text)
    stem = path.stem.upper()
    new_stem = PROGRAMS.get(stem, stem)
    (out_dir / f"{new_stem}{path.suffix}").write_text(text, encoding="latin-1")
    return stem, new_stem


def convert_bms(path, out_dir):
    text = path.read_text(encoding="latin-1")
    stem = path.stem.upper()
    new = MAPSETS[stem]
    # DFHMSD label is in column 1; both names are 7 chars so columns stay aligned
    text = re.sub(rf"^{stem}(?=\s+DFHMSD)", new, text, flags=re.M)
    (out_dir / f"{new}{path.suffix}").write_text(text, encoding="latin-1")
    changes.append((path.name, stem, new))
    return stem, new


def convert_csd(path, out_dir):
    text = path.read_text(encoding="latin-1")
    kinds = "PROGRAM|MAPSET|TRANSACTION|FILE|LIBRARY|TDQUEUE"
    text = re.sub(rf"\b({kinds})\(([A-Z0-9@#$]+)\)",
                  lambda m: f"{m.group(1)}({ALL.get(m.group(2), m.group(2))})", text)
    text = text.replace("GROUP(CARDDEMO)", "GROUP(MATEAR)")
    text = text.replace("AWS.M2.CARDDEMO.", "MATEAR.CARDDEMO.")
    (out_dir / "MATEAR.CSD").write_text(text, encoding="latin-1")
    return text


def main():
    for sub in ("cbl", "cpy", "bms", "csd"):
        (OUT / sub).mkdir(parents=True, exist_ok=True)

    renamed = []
    for p in sorted((SRC / "cbl").iterdir()):
        if p.stem.upper() in PROGRAMS:          # online CICS programs only
            renamed.append(("cbl",) + convert_cobol(p, OUT / "cbl"))
    for p in sorted((SRC / "cpy").iterdir()):
        before = p.read_text(encoding="latin-1")
        after = literal_sub(before, p.name)
        if after != before:
            (OUT / "cpy" / p.name).write_text(after, encoding="latin-1")
            renamed.append(("cpy", p.stem, p.stem))
    for p in sorted((SRC / "bms").iterdir()):
        renamed.append(("bms",) + convert_bms(p, OUT / "bms"))
    csd = convert_csd(SRC / "csd" / "CARDDEMO.CSD", OUT / "csd")

    # mapping table
    rows = ["type,old,new"]
    for kind, table in (("TRANSACTION", TRANSACTIONS), ("PROGRAM", PROGRAMS),
                        ("MAPSET", MAPSETS), ("FILE", FILES),
                        ("LIBRARY", LIBRARIES), ("TDQUEUE", TDQUEUES)):
        rows += [f"{kind},{o},{n}" for o, n in table.items()]
    (OUT / "MAPPING.csv").write_text("\n".join(rows) + "\n")

    # sanity: every resource name in the new CSD starts with MAR, group is MATEAR
    names = re.findall(r"DEFINE \w+\(([A-Z0-9@#$]+)\)", csd)
    bad = [n for n in names if not n.startswith("MAR")]
    groups = set(re.findall(r"GROUP\(([A-Z0-9]+)\)", csd))
    print(f"CSD: {len(names)} definitions, non-MAR names: {bad}, groups: {groups}")
    print(f"literal replacements: {len(changes)}")
    for kind, old, new in renamed:
        print(f"  {kind:4} {old:9} -> {new}")


main()
