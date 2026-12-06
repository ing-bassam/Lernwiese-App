#!/usr/bin/env python3
"""Collects every German text the app shows or reads aloud into i18n/texte_de.tsv.

The list is the starting point for translations (Arabic first, then English): one line per text with the file,
the line and the kind (UI = button/label/heading, INHALT = game content and spoken sentences).
It only reads the Swift sources; nothing in the app changes. Run it again after adding texts:

    python3 scripts/collect_texts.py
"""
import csv
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
SOURCES = ROOT / "Lernwiese"
OUT = ROOT / "i18n" / "texte_de.tsv"

UI_CALL = re.compile(
    r'\b(Text|Button|Label|Toggle|Section|LabeledContent|navigationTitle|Picker|Stepper|accessibilityLabel|'
    r'accessibilityHint|BigButton|MascotSays|RoundIconButton)\(\s*(?:title:\s*|text:\s*|label:\s*)?"((?:[^"\\]|\\.)*)"')
STRING = re.compile(r'"((?:[^"\\]|\\.)*)"')
GERMAN_HINT = re.compile(r"[äöüÄÖÜß]|\b(der|die|das|und|ist|ein|eine|nicht|noch|mit|wo|was|wie|du|dein)\b", re.I)
SKIP_DIRS = {"Demo"}
# Voice names and language codes, not texts for children.
SKIP_FILES = {"AppLanguage.swift"}


def is_text(value: str) -> bool:
    plain = re.sub(r"\\\(.*?\)", "", value).strip()
    if len(plain) < 2 or not re.search(r"[A-Za-zÄÖÜäöüß]", plain):
        return False
    if "://" in plain or "@" in plain or re.fullmatch(r"[a-z]{2}([-_][A-Z0-9]{2,3})?", plain):  # links, locales
        return False
    if re.fullmatch(r"[a-z]+(\.[a-z]+)+", plain):  # SF Symbol names like "speaker.wave.2.fill"
        return False
    if re.fullmatch(r"[a-z][A-Za-z0-9]*", plain) and not GERMAN_HINT.search(plain):  # identifiers, keys
        return False
    if re.fullmatch(r"[A-G][#b]?\d(:\d+(\.\d+)?)?( .*)?", plain):  # notes in Songs.swift
        return False
    return True


def main() -> None:
    rows = []
    seen = set()
    for path in sorted(SOURCES.rglob("*.swift")):
        if SKIP_DIRS & set(path.relative_to(SOURCES).parts) or path.name in SKIP_FILES:
            continue
        rel = path.relative_to(ROOT).as_posix()
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
            stripped = line.strip()
            if stripped.startswith("//") or stripped.startswith("///") or "Logger" in line:
                continue
            ui_values = {m.group(2) for m in UI_CALL.finditer(line)}
            for match in STRING.finditer(line):
                value = match.group(1)
                if not is_text(value):
                    continue
                kind = "UI" if value in ui_values else "INHALT"
                key = (kind, value)
                if key in seen:
                    continue
                seen.add(key)
                rows.append((kind, rel, number, value))
    OUT.parent.mkdir(exist_ok=True)
    with OUT.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t", lineterminator="\n")
        writer.writerow(["art", "datei", "zeile", "deutsch"])
        writer.writerows(rows)
    ui = sum(1 for r in rows if r[0] == "UI")
    print(f"{len(rows)} Texte ({ui} UI, {len(rows) - ui} Inhalt) -> {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
