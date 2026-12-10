#!/usr/bin/env python3
"""Generate manuscripts.bib and manuscript_index_entries.tex from manuscripts.csv."""

import csv
import re
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_PATH = ROOT / "manuscripts.csv"
BIB_PATH = ROOT / "manuscripts.bib"
INDEX_PATH = ROOT / "manuscript_index_entries.tex"

SPECIALS = {
    "\\": r"\textbackslash{}",
    "{": r"\{",
    "}": r"\}",
    "~": r"\textasciitilde{}",
    "^": r"\textasciicircum{}",
    "&": r"\&",
    "%": r"\%",
    "$": r"\$",
    "#": r"\#",
    "_": r"\_",
}


def clean(value):
    value = (value or "").strip().replace("\ufeff", "")
    return re.sub(r"\s+", " ", value)


def tex_escape(value):
    return "".join(SPECIALS.get(ch, ch) for ch in clean(value))


def ascii_sort(value):
    value = clean(value).lower()
    value = unicodedata.normalize("NFKD", value)
    value = "".join(ch for ch in value if not unicodedata.combining(ch))
    value = value.replace("&", " and ")
    value = re.sub(r"[^a-z0-9]+", " ", value)
    return re.sub(r"\s+", " ", value).strip() or "unknown"


def index_display(value):
    value = tex_escape(value)
    return value.replace('"', '""').replace("@", '"@').replace("!", '"!').replace("|", '"|')


def index_part(value):
    return f"{ascii_sort(value)}@{index_display(value)}"


def parse_date(value):
    value = clean(value)
    if not value:
        return "", ""
    if re.fullmatch(r"\d{4}", value):
        return value, ""
    match = re.fullmatch(r"(\d{4})\s*[-–]\s*(\d{4})", value)
    if match:
        start, end = match.groups()
        return (start if start == end else f"{start}/{end}"), ""
    return "", value


def location(city, country):
    return ", ".join(part for part in [clean(city), clean(country)] if part)


def display_label(record_title, city, institution, call_number):
    city = clean(city)
    institution = clean(institution)
    call_number = clean(call_number)
    if city and institution and call_number:
        return f"{city}, {institution}, {call_number}"
    return clean(record_title) or ", ".join(part for part in [city, institution, call_number] if part)


def field_line(name, value):
    if not value:
        return None
    return f"  {name:<12}= {{{value}}},"


def main():
    with CSV_PATH.open(encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        required = {"Manuscript H-ID", "Manuscript Record Title",
                    "Holding Institution Record Title", "Country",
                    "Institution City", "Call number", "Ms Dating"}
        missing = required - set(reader.fieldnames or [])
        if missing:
            raise ValueError("Missing CSV columns: " + ", ".join(sorted(missing)))
        rows = list(reader)

    bib_entries = []
    index_lines = [
        "% Generated from manuscripts.csv. Do not edit by hand.",
        "% These definitions make the Manuscripts index sort as Country > City > Manuscript.",
    ]

    seen = set()
    for row_number, row in enumerate(rows, start=2):
        heuristid = clean(row.get("Manuscript H-ID"))
        if not heuristid and not any(clean(v) for v in row.values()):
            continue
        if not re.fullmatch(r"[0-9]+", heuristid):
            raise ValueError(f"CSV row {row_number}: Manuscript H-ID must contain only digits")
        if heuristid in seen:
            raise ValueError(f"CSV row {row_number}: duplicate Manuscript H-ID {heuristid}")
        seen.add(heuristid)

        key = "ms" + re.sub(r"\D", "", heuristid)
        record_title = clean(row.get("Manuscript Record Title"))
        institution = clean(row.get("Holding Institution Record Title"))
        country = clean(row.get("Country")) or "Unknown country"
        city = clean(row.get("Institution City")) or "Unknown city"
        call_number = clean(row.get("Call number"))
        date, prose_date = parse_date(row.get("Ms Dating"))
        label = display_label(record_title, city, institution, call_number)

        fields = [
            ("shorthand", tex_escape(label)),
            ("institution", tex_escape(institution)),
            ("title", tex_escape(call_number)),
            ("location", tex_escape(location(city, country))),
            ("date", tex_escape(date)),
            ("heuristid", tex_escape(heuristid)),
            ("note", f"Dating: {tex_escape(prose_date)}" if prose_date else ""),
            ("keywords", "manuscript"),
        ]

        lines = [f"@manuscript{{{key},"]
        for name, value in fields:
            line = field_line(name, value)
            if line:
                lines.append(line)
        lines[-1] = lines[-1].rstrip(",")
        lines.append("}")
        bib_entries.append("\n".join(lines))

        index_entry = "!".join(
            [
                index_part(country),
                index_part(city),
                f"{ascii_sort(label)}@\\protect\\mslabel{{{key}}}",
            ]
        )
        index_lines.append(
            f"\\expandafter\\def\\csname msindex@{key}\\endcsname"
            f"{{\\index[manuscripts]{{{index_entry}}}}}"
        )

    BIB_PATH.write_text("\n\n".join(bib_entries) + "\n", encoding="utf-8")
    INDEX_PATH.write_text("\n".join(index_lines) + "\n", encoding="utf-8")
    print(f"Wrote {BIB_PATH.relative_to(ROOT)}")
    print(f"Wrote {INDEX_PATH.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
