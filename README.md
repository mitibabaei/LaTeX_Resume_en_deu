# CV Template (LaTeX) — English & Deutsch

A clean, two-page CV template built with LaTeX and XeLaTeX. It comes in two versions with the same layout:

| File | Language |
|---|---|
| `CV_Template_EN.tex` | English |
| `CV_Template_DE.tex` | Deutsch |

Both files use the custom class `my_cv.cls`, which must be in the same folder.

## Preview

**[CV_Showcase.pdf](CV_Showcase.pdf)** shows what the template looks like:

1. A one-page guide that explains how to fill in each section
2. A filled-in English example
3. The same example in German

The person in the examples (Alice Wonder, a data scientist in AI with names borrowed from *Alice in Wonderland*) is fictional, and so are all companies, universities, addresses and contact details. The photo is a neutral silhouette (`example_avatar.png`). The showcase is built from `CV_Showcase.tex`. To make your own CV, start from `CV_Template_EN.tex` or `CV_Template_DE.tex`.

## CV sections

1. **Header**: job titles, photo, name, pronouns (optional), short profile, contact details and links
2. **Work Experience**: a detailed entry (two areas of work) and a short entry (one task list)
3. **Professional Development**: courses and trainings
4. **Education**: degrees, highest first
5. **Skills**: languages and technical skills, each rated 1–4
6. **Certifications**: optional, shown by default
7. **Voluntary Activities**

## How to use

1. Copy or fork this repository.
2. Open `CV_Template_EN.tex` or `CV_Template_DE.tex`.
3. Replace every `\ph{...}` with your own text:
   ```latex
   \positionAndCompanyLine{\ph{Job Title}}{\ph{Company / Organization}}{\ph{MM/YYYY} - \ph{MM/YYYY}}
   % becomes
   \positionAndCompanyLine{Data Analyst}{Example GmbH}{01/2022 - 06/2024}
   ```
   In the PDF, any placeholder you have not filled in yet appears as **[red text]**, so you can see what is missing.
4. Read the comments that start with `% >>>`. They explain what to enter in each section. They do not appear in the PDF.
5. Save your photo as `photo.jpg` in this folder, or change `\photofile` in the preamble. If there is no photo, a grey box is shown.
6. Compile:
   ```bash
   xelatex CV_Template_EN.tex
   xelatex CV_Template_DE.tex
   ```
   No LaTeX on your computer? Use Overleaf in your browser (see below).

## Open in Overleaf

[Overleaf](https://www.overleaf.com) is a free online LaTeX editor, so you don't need to install anything.

1. **Download the template.** On this GitHub page, click **Code → Download ZIP**.
2. **Upload it to Overleaf.** Log in to Overleaf and click **New Project → Upload Project**. Then select the ZIP file. Don't unzip it first; Overleaf does that for you.
3. **Set the compiler to XeLaTeX.** Open **Menu** (top left). Under **Settings**, set **Compiler** to **XeLaTeX**. The template does not compile with the default pdfLaTeX.
4. **Choose your language.** In the same menu, set **Main document** to `CV_Template_EN.tex` or `CV_Template_DE.tex`.
5. **Add your photo.** Click the **Upload** icon above the file list and upload your photo. Name it `photo.jpg`, or change `\photofile` in the `.tex` file.
6. **Fill in and compile.** Replace the `\ph{...}` placeholders and click **Recompile**. To save the PDF, click the **Download PDF** icon above the preview.

> **Tip:** On a paid Overleaf plan, you can also use **New Project → Import from GitHub** to import a fork of this repository directly and keep it in sync.

If Overleaf shows a font error, see the font notes under [Requirements](#requirements).

### Skill levels

Write `\level{n}` after a skill to show its level with dots (n = 1 to 4):

```latex
Python \level{4}   % ●●●●  expert
SQL    \level{2}   % ●●○○  intermediate
```

### Adding or removing entries

Each entry is marked with a dashed comment line, for example `%---- Job 1 ----`. To add an entry, copy a whole block. To remove one, delete the block. Delete any bullet point or contact line you do not need.

### Hiding the Certifications section

The Certifications section is shown by default. To hide it, add a line `\iffalse` directly before `\cvSection{Certifications}` and a line `\fi` after the last `\vspace` of the section.

## Requirements

- A TeX distribution with XeLaTeX (TeX Live, MiKTeX or Overleaf)
- These LaTeX packages: `fontawesome5`, `fontspec`, `titlesec`, `xhfill`, `changepage`, `hyphenat`, `ragged2e`, `multicol`, `setspace`
- **Fonts:** the templates load ArialMT font files from the `fonts/` folder (`ArialMT-Light.ttf`, `ArialMT-Medium.ttf`, `ArialMT-Italic.ttf`). If you don't have these files, replace the `\setmainfont{ArialMT}[...]` block with a font installed on your system, for example `\setmainfont{Arial}`.
- `my_cv.cls` sets **Roboto** as the default font. If Roboto is not installed, either install it or delete the line `\setmainfont{Roboto}` in `my_cv.cls`. The template sets its own font afterwards anyway.

---

## Kurzanleitung (Deutsch)

1. Repository kopieren oder forken und `CV_Template_DE.tex` öffnen.
2. Jedes `\ph{...}` durch Ihre eigenen Angaben ersetzen. Nicht ausgefüllte Platzhalter erscheinen im PDF als **[roter Text]**.
3. Die Hinweise in den Kommentaren `% >>>` lesen. Sie erklären, was in jeden Abschnitt gehört.
4. Ihr Foto als `photo.jpg` in diesen Ordner legen.
5. Kenntnisstand mit `\level{1}` (Grundkenntnisse) bis `\level{4}` (Expertenwissen) angeben.
6. Mit **XeLaTeX** kompilieren: `xelatex CV_Template_DE.tex`

**Mit Overleaf (ohne Installation):**

1. Auf GitHub **Code → Download ZIP** klicken.
2. In Overleaf **New Project → Upload Project** wählen und die ZIP-Datei hochladen. Sie müssen sie vorher nicht entpacken.
3. Unter **Menu → Settings** den **Compiler** auf **XeLaTeX** und das **Main document** auf `CV_Template_DE.tex` stellen.
4. Ihr Foto über das **Upload**-Symbol hochladen und `photo.jpg` nennen.
5. Platzhalter ausfüllen, auf **Recompile** klicken und das PDF herunterladen.
