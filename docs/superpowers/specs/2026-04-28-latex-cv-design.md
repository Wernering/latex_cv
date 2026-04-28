# LaTeX CV — Design Spec
Date: 2026-04-28

## Purpose
Tech/software engineering CV, with enough generality to work across industries.
Optimized for human recruiters and LLM/ATS screening — no special rendering, no dot-rated skills, plain text where possible.

## Layout
Two-column sidebar layout:
- **Sidebar** (38% width, left): Contact, Links, Skills, Tools, Languages, Education
- **Main** (62% width, right): Header → Summary → Experience → Projects → Certifications → Open Source
- Full-width header above both columns: name + tagline

## Style
- Background: white/light grey
- Accent color: teal (`#008080`) — used for section headings and dividers
- No skill rating dots, no tag pills — plain comma-separated text for skills/tools
- Font: system font via fontspec (XeLaTeX)
- Paper: A4

## File Structure
```
latex_cv/
├── cv.cls              # all layout/style logic
├── main.tex            # pure content only
├── Makefile            # build, clean, watch
├── output/             # compiled PDFs (gitignored)
├── versions/           # future alternate .cls files
└── .gitignore
```

## LaTeX Architecture

### cv.cls responsibilities
- Page geometry (A4, margins)
- Two-column layout via `paracol` package (38/62 split)
- Color definitions
- Custom environments: `sidebar`, `maincolumn`
- Custom commands: `\name`, `\tagline`, `\makeheader`, `\cvsection`, `\cventry`, `\cvproject`, `\cvcert`, `\cvcontact`, `\cvlink`, `\cvsublang`
- Font setup via `fontspec`

### main.tex structure
```latex
\documentclass{cv}

\name{Your Name}
\tagline{Software Engineer}

\begin{document}
\makeheader

\begin{sidebar}
  \cvcontact{email}{phone}{location}
  \cvlink{GitHub}{url}
  \cvsection{Skills}
  Python, TypeScript, Rust, Go
  \cvsection{Tools}
  Docker, Kubernetes, Git
  \cvsection{Languages}
  \cvsublang{English}{Native}
  \cvsection{Education}
  ...
\end{sidebar}

\begin{maincolumn}
  \cvsection{Summary}
  ...
  \cvsection{Experience}
  \cventry{Role}{Company}{Date}{
    \item Achievement
  }
  \cvsection{Projects}
  \cvproject{Name}{Stack}{Description}
  \cvsection{Certifications}
  \cvcert{Name}{Year}
\end{maincolumn}
\end{document}
```

## Commands Reference

| Command | Args | Purpose |
|---|---|---|
| `\name` | `{name}` | Full name in header |
| `\tagline` | `{text}` | Role/tagline in header |
| `\makeheader` | — | Renders full-width name+tagline block |
| `\cvsection` | `{title}` | Teal underlined section heading |
| `\cvcontact` | `{email}{phone}{location}` | Contact block in sidebar |
| `\cvlink` | `{label}{url}` | Clickable link row |
| `\cvsublang` | `{language}{level}` | Language + proficiency |
| `\cventry` | `{role}{company}{dates}{items}` | Work experience entry |
| `\cvproject` | `{name}{stack}{description}` | Project entry |
| `\cvcert` | `{name}{year}` | Certification line |

## Build System

```makefile
all: output/main.pdf

output/main.pdf: main.tex cv.cls
	mkdir -p output
	xelatex -output-directory=output main.tex
	xelatex -output-directory=output main.tex

clean:
	rm -rf output/

watch:
	while inotifywait -e modify main.tex cv.cls; do make all; done
```

Compiler: **xelatex** (required for fontspec/system fonts).
`watch` requires `inotify-tools`.

## Key Decisions
- Plain text skills (no dots, no pills) — LLM/ATS safe
- `\cvtag` not included — eliminated for simplicity
- Custom `.cls` over `moderncv` — full control, supports multiple versions in repo
- `output/` gitignored — only source committed
- Two xelatex passes — standard for cross-reference resolution
