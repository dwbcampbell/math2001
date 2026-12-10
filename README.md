# The Mechanics of Proof

This repository is a fork of [hrmacbeth/math2001](https://github.com/hrmacbeth/math2001), the Lean code for the book [The Mechanics of Proof](https://hrmacbeth.github.io/math2001), by [Heather Macbeth](https://faculty.fordham.edu/hmacbeth1), developed for the course Math 2001 at Fordham University.

The Lean files corresponding to each chapter of the book are in the folder [`Math2001`](Math2001).

You can run the code on the web using GitHub Codespaces, by clicking this link:

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/dwbcampbell/math2001)

(You will need a GitHub account. Personal accounts get a monthly allowance of free Codespaces use.) This is the easiest way to get started if you have never used Lean before.  The first time, it takes several minutes to set up the workspace: it installs Lean, downloads the precompiled Lean mathematical library, and builds the book's own library.  Wait until the setup finishes before opening a Lean file.  If the Lean Infoview panel stays blank in Safari, use Chrome instead, or turn off Safari's "Prevent cross-site tracking" setting (Safari > Settings > Privacy) and reload the page.  Your codespace will be accessible later from your [Codespaces page](https://github.com/codespaces).

The same setup, in the `.devcontainer` folder, also works with other services that support Dev Containers, such as Ona (formerly Gitpod), and with VS Code's Dev Containers extension on your own computer.

You can also [install Lean](https://leanprover-community.github.io/get_started.html) to your own computer, then clone this repository to your computer by typing `git clone https://github.com/dwbcampbell/math2001.git` at the command line.  This will let you run the code on your computer.

**Note for macOS.** This project uses Lean 4.3.0, from 2023, whose bundled linker makes programs that recent versions of macOS refuse to run: the setup fails with a `dyld` error mentioning `SG_READ_ONLY`.  To avoid this, have Lean use Apple's compiler instead by setting `LEAN_CC=/usr/bin/clang` for the setup commands, run in the repository folder:

```bash
export LEAN_CC=/usr/bin/clang
lake exe cache get
lake build Library
lake build AutograderLib
```

You only need this when something is built: the first setup, and again if you delete the `.lake` folder or an update makes Lake rebuild.  Opening and editing the book's files in VS Code needs no special setting.
