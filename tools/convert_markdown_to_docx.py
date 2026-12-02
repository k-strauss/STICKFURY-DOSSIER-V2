#!/usr/bin/env python3
"""Convertit les documents Markdown du dépôt en DOCX lisibles dans LibreOffice."""
from pathlib import Path
import re, zipfile
from docx import Document
from docx.shared import Pt, Inches
from docx.enum.text import WD_ALIGN_PARAGRAPH

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "DOCX_LIBREOFFICE"
OUT.mkdir(exist_ok=True)
EXCLUDE = {".git", ".github", "DOCX_LIBREOFFICE", "node_modules", ".godot"}

def safe_target(md: Path) -> Path:
    rel = md.relative_to(ROOT).with_suffix(".docx")
    target = OUT / rel
    target.parent.mkdir(parents=True, exist_ok=True)
    return target

def inline_runs(paragraph, text):
    # Mise en forme légère **gras**, *italique* et code inline.
    parts = re.split(r"(\*\*.*?\*\*|\*.*?\*|`[^`]*`)", text)
    for part in parts:
        if not part: continue
        if part.startswith("**") and part.endswith("**"):
            paragraph.add_run(part[2:-2]).bold = True
        elif part.startswith("*") and part.endswith("*"):
            paragraph.add_run(part[1:-1]).italic = True
        elif part.startswith("`") and part.endswith("`"):
            r = paragraph.add_run(part[1:-1]); r.font.name = "Consolas"; r.font.size = Pt(9)
        else:
            paragraph.add_run(part)

def convert(md: Path):
    doc = Document()
    sec = doc.sections[0]
    sec.top_margin = Inches(.7); sec.bottom_margin = Inches(.7)
    styles = doc.styles
    styles["Normal"].font.name = "Arial"; styles["Normal"].font.size = Pt(10)
    styles["Title"].font.name = "Arial"
    text = md.read_text(encoding="utf-8", errors="replace").splitlines()
    in_code = False; code_lines = []; in_table = False; table_lines = []
    def flush_table():
        nonlocal table_lines
        rows = []
        for line in table_lines:
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            if all(re.fullmatch(r":?-{3,}:?", c or "-") for c in cells): continue
            rows.append(cells)
        if rows:
            width = max(map(len, rows))
            t = doc.add_table(rows=0, cols=width); t.style = "Light Shading Accent 1"
            for row in rows:
                cells = t.add_row().cells
                for i in range(width):
                    cells[i].text = row[i] if i < len(row) else ""
        table_lines = []
    for line in text:
        if line.strip().startswith("```"):
            if not in_code:
                if in_table: flush_table(); in_table=False
                in_code=True; code_lines=[]
            else:
                p=doc.add_paragraph()
                p.paragraph_format.left_indent=Inches(.2)
                r=p.add_run("\n".join(code_lines)); r.font.name="Consolas"; r.font.size=Pt(8)
                in_code=False
            continue
        if in_code: code_lines.append(line); continue
        if line.strip().startswith("|") and "|" in line[1:]:
            in_table=True; table_lines.append(line); continue
        if in_table: flush_table(); in_table=False
        s=line.strip()
        if not s: continue
        if s.startswith("# "): doc.add_heading(s[2:], 0)
        elif s.startswith("## "): doc.add_heading(s[3:], 1)
        elif s.startswith("### "): doc.add_heading(s[4:], 2)
        elif s.startswith("#### "): doc.add_heading(s[5:], 3)
        elif re.match(r"^[-*+] ", s):
            p=doc.add_paragraph(style="List Bullet"); inline_runs(p, s[2:])
        elif re.match(r"^\d+[.)] ", s):
            p=doc.add_paragraph(style="List Number"); inline_runs(p, re.sub(r"^\d+[.)] ", "", s))
        elif s.startswith("> "):
            p=doc.add_paragraph(style="Quote"); inline_runs(p, s[2:])
        else:
            p=doc.add_paragraph(); inline_runs(p, s)
    if in_table: flush_table()
    if in_code:
        p=doc.add_paragraph(); r=p.add_run("\n".join(code_lines)); r.font.name="Consolas"; r.font.size=Pt(8)
    # Pied de page avec chemin source
    for section in doc.sections:
        f=section.footer.paragraphs[0]
        f.alignment=WD_ALIGN_PARAGRAPH.RIGHT
        rr=f.add_run(f"STICKFURY • Source : {md.relative_to(ROOT)}"); rr.font.size=Pt(8)
    target=safe_target(md); doc.save(target); return target

markdown=[]
for p in ROOT.rglob("*.md"):
    if any(part in EXCLUDE for part in p.parts): continue
    markdown.append(p)
converted=[]
for p in sorted(markdown):
    converted.append(convert(p))
zip_path = ROOT / "STICKFURY_DOCX_LIBREOFFICE.zip"
with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
    for p in converted: z.write(p, p.relative_to(OUT))
print(f"{len(converted)} fichiers Markdown convertis en DOCX.")
print(f"Archive créée : {zip_path}")
