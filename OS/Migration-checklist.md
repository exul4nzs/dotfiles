# Personal + University OS Migration Checklist

Scope: `Documents\Personal` and `Documents\University` only. This checklist is based on the folder names currently present; check the actual files before wiping or retiring the old OS.

## 1. Before copying

- [ ] Make a separate backup of both complete folder trees, including hidden files and folders.
- [ ] In each Git repository, check `git status` and save uncommitted, untracked, and ignored files. Push or separately back up local-only commits and branches. Keep `.git` when preserving the working copy.
- [ ] Check Windows `.lnk` shortcuts in course folders: they may point outside these two trees and do not contain the target documents. Record each target and copy the original file or folder.
- [ ] Treat `.env` and other credential/configuration files as sensitive. Store secrets in an encrypted backup or password manager; recreate or rotate them on the new OS rather than placing plaintext secrets in a general backup.
- [ ] Verify the backup by comparing file counts and opening a sample of documents, source files, archives, and project files.

## 2. Personal

### GitHub checkouts

- [ ] Check `Personal\GitHub\` and preserve local work in:
  - [ ] `altium-library`
  - [ ] `flask`
  - [ ] `greenGiant`
  - [ ] `itsgiving`
  - [ ] `KiCAD_Themes`
  - [ ] `manim`
  - [ ] `Manware-s-AI-Learning-Toolkit`
  - [ ] `Rizal-Website`
- [ ] In each checkout, look for source, project assets, local configuration, and uncommitted changes—not just files already tracked by Git.

### Projects

- [ ] Check `Personal\Projects\Exulanzis IEE\` and preserve the project folders `Aether`, `Exulanzis`, `Omphalos`, `Schedulius`, `VimCAD`, and `ZverCAD`.
- [ ] For `Schedulius`, include its source and Tauri configuration (`src`, `src-tauri`, `public`, project manifests and lockfiles).
- [ ] Keep the image assets alongside the projects if they are still used.
- [ ] In `Personal\Projects\Truth Table Solver\`, keep `main.c` and any other source or input files. `main.exe` is a Windows build and may need to be rebuilt.

### Training and engineering work

- [ ] Check every language/project folder under `Personal\Training-Arc\`: `C`, `C++`, `Engineering`, `Frontend`, `Javascript`, `Lean`, `Odin`, `Python`, and `Rust`.
- [ ] Preserve source, Cargo or other project manifests, learning notes, prompts/instructions, editor settings, test data, and project assets.
- [ ] In `Training-Arc\Engineering\`, pay special attention to Altium libraries/projects, SolidWorks work and resources, and codesigned models. Keep the original CAD/library files and their linked dependencies.
- [ ] Preserve reusable design libraries and source assets, including Altium/KiCad symbols, footprints, schematics, PCB documents, and 3D model files where present.

## 3. University

### Academics and course materials

- [ ] Back up all of `University\Computer Engineering\Academics\`, including `1st Year - Freshmen`, `2nd Year - Sophomore`, `3rd Year - Junior`, and `4th Year - Senior`, with every semester, extra, and course folder inside.
- [ ] Include course deliverables and working files—not only PDFs. Look for documents, spreadsheets, slides, notebooks, code, datasets, images, archives, and CAD/design files.
- [ ] Preserve the course specification PDFs at the Academics level.
- [ ] Resolve `.lnk` files and copy their actual targets; do not assume the shortcuts will work on the new OS.
- [ ] Check `University\Computer Engineering\Extracurriculars\LearnLens\`:
  - [ ] Preserve source and project documentation (`backend`, `frontend`, `src`, tests, scripts, README/quickstart, and implementation/research documents).
  - [ ] Preserve important data and model assets in `data` and `models` (including archives, CSV/Parquet files, schemas, evaluation reports, and trained model files).
  - [ ] Keep `pyproject.toml`, `uv.lock`, `.python-version`, `.env.example`, and editor/project configuration so the environment can be recreated.
  - [ ] Handle `.env` separately as a secret. Do not rely on `.venv` to recreate Python; reinstall dependencies from the project manifest and lockfile.

### Reference material

- [ ] Check all of `University\Computer Engineering\Resources\`, especially `Computer Engineering E-Books` and `Literature`.
- [ ] Check `University\THE ENGINEERING BIG 4\`, including the Mathematics subject folders, Civil Engineering materials, and the top-level course-specification PDFs and `Roadmap.md`.
- [ ] Keep original filenames and folder organization so course and reference materials remain searchable.

## 4. Recreate on the new OS

- [ ] Install the required applications/toolchains for the projects you still use (for example Python, Node.js, Rust, C/C++, Altium, KiCad, and SolidWorks as applicable).
- [ ] Recreate environments from project manifests and lockfiles. Usually do **not** migrate `node_modules`, `.venv`/`venv`, `__pycache__`, or build output; these are regenerable and may be OS-specific.
- [ ] Rebuild Windows-only `.exe`, `.pdb`, and `.bat` outputs on the new OS where supported; retain the source and build instructions.
- [ ] Open representative academic documents, source projects, CAD projects, and LearnLens data/model files on the new OS and verify linked assets and paths.
- [ ] Keep the old copy until the new setup is checked and the backup has been independently verified.
