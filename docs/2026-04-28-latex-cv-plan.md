# LaTeX CV Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Scaffold a two-column LaTeX CV with custom class, sample content, and build system.

**Architecture:** `cv.cls` owns all layout/style. `main.tex` is pure content. 38/62 sidebar/main split via `paracol`. Compiled with `xelatex`.

**Tech Stack:** XeLaTeX, paracol, geometry, xcolor, fontspec, hyperref, enumitem, parskip

---

## Task 1: Scaffold

**Files:** `Makefile`, `versions/.gitkeep`

- [ ] Create `Makefile` with `all` (two xelatex passes into `output/`), `clean` (`rm -rf output/`), `watch` (inotifywait loop on `main.tex` + `cv.cls`)
- [ ] `mkdir -p versions && touch versions/.gitkeep`
- [ ] `git add Makefile versions/.gitkeep && git commit -m "chore: scaffold"`

---

## Task 2: cv.cls — base, packages, geometry, colors

**Files:** `cv.cls`, `main.tex`

- [ ] Create `cv.cls`: class built on `article` (10pt, a4paper). Load: `geometry` (top/bottom 1.5cm, left/right 1.2cm), `paracol`, `xcolor` (define `accentcolor` = `#008080`), `fontspec`, `hyperref` (colorlinks, urlcolor=accentcolor), `enumitem`, `parskip`, `microtype`
- [ ] Create minimal `main.tex` (`\documentclass{cv}`, `\begin{document}Hello\end{document}`)
- [ ] `make all` — verify `output/main.pdf` created, no errors
- [ ] `git commit -m "feat: cv.cls base class"`

---

## Task 3: cv.cls — header

**Files:** `cv.cls`, `main.tex`

- [ ] Add `\name{#1}` and `\tagline{#1}` — store into internal macros
- [ ] Add `\makeheader` — full-width block: name (large, bold, dark grey), tagline (normal, teal), teal horizontal rule beneath
- [ ] Update `main.tex` to call `\name`, `\tagline`, `\makeheader`; `make all` — verify header renders
- [ ] `git commit -m "feat: header with name, tagline, rule"`

---

## Task 4: cv.cls — two-column layout and \cvsection

**Files:** `cv.cls`, `main.tex`

- [ ] Add `sidebar` environment: opens `paracol{2}`, sets column ratio 0.38, applies `gray!10` background to left column
- [ ] Add `maincolumn` environment: right column of the same `paracol`; closes `paracol` on `\end{maincolumn}`
- [ ] Add `\cvsection{title}`: bold uppercase teal label + teal rule beneath
- [ ] Update `main.tex` with stub sidebar + maincolumn; `make all` — verify two columns with section headings
- [ ] `git commit -m "feat: two-column layout and cvsection"`

---

## Task 5: cv.cls — sidebar commands

**Files:** `cv.cls`, `main.tex`

- [ ] `\cvcontact{email}{phone}{location}` — three lines, small font
- [ ] `\cvlink{label}{url}` — one line, teal hyperlink
- [ ] `\cvsublang{language}{level}` — one line: `Language — Level`
- [ ] Test in `main.tex` sidebar with contact, link, skills (plain text), tools (plain text), languages; `make all`
- [ ] `git commit -m "feat: sidebar commands"`

---

## Task 6: cv.cls — main column commands

**Files:** `cv.cls`, `main.tex`

- [ ] `\cventry{role}{company}{dates}{items}` — role bold + dates right-aligned, company teal below, then `itemize` body (caller passes raw `\item` lines, no `\begin{itemize}`)
- [ ] `\cvproject{name}{stack}{description}` — name bold, stack grey, description below
- [ ] `\cvcert{name}{year}` — name left, year right-aligned, small grey
- [ ] Fill `main.tex` with realistic fictional content (2 jobs, 1 project, 1 cert, full sidebar); `make clean && make all` — verify one-page clean output
- [ ] `git commit -m "feat: main column commands + complete sample CV"`

---

**Spec coverage:** layout ✓ colors ✓ header ✓ all commands ✓ plain-text skills ✓ Makefile ✓ sample content ✓
