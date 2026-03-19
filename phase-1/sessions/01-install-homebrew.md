# Session 1 — Install Homebrew

**Phase:** 1 | **Estimated time:** 15 min | **Prereqs:** None

## The one concept

Homebrew is the package manager for macOS: like an app store for developer tools, so you can install PostgreSQL and other software with one terminal command instead of hunting for installers.

## The problem without it

Without a package manager, you’d download PostgreSQL from the website, deal with `.dmg`/`.pkg` installers, and manually update or uninstall. Homebrew gives you one place to install, upgrade, and remove software from the terminal.

## Step-by-step build

1. Open **Terminal** (Spotlight: `Cmd + Space`, type `Terminal`, Enter).

2. Install Homebrew (copy-paste the full line from [brew.sh](https://brew.sh); as of 2024 it looks like this):

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

3. When prompted, enter your Mac password. Wait for the install to finish.

4. If the installer says “Next steps”, run the two commands it prints (they add Homebrew to your PATH). They look like:

```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

   (On Intel Macs the path may be `/usr/local/bin/brew`; use what the installer prints.)

5. Verify Homebrew:

```bash
brew --version
```

   You should see something like `Homebrew 4.x.x`.

## The concept explained

Homebrew installs packages under `/opt/homebrew` (Apple Silicon) or `/usr/local` (Intel). It keeps its own list of formulae (packages). When you run `brew install postgresql@16`, it downloads the right build, installs it, and links binaries so you can run `psql` from any terminal. Updates are `brew upgrade`, removal is `brew uninstall`. For this curriculum we use it to install PostgreSQL 16 and (optionally) GUI tools.

## Mini project

- **Deliverable:** A terminal screenshot or note showing `brew --version` and the path to `brew` from `which brew`.
- **Time:** ~5 min.
- **Steps:** Run `brew --version` and `which brew`. Note whether you’re on Apple Silicon (`/opt/homebrew`) or Intel (`/usr/local`).

## Check your understanding

1. What is Homebrew, in one sentence?  
2. Why do we run the “Next steps” commands after installing Homebrew?  
3. How would you check that Homebrew is on your PATH?

<details>
<summary>Answers</summary>

1. Homebrew is the package manager for macOS; it installs and manages software from the command line.  
2. So the shell can find the `brew` command; the installer puts binaries in a directory that isn’t in PATH until you add it.  
3. Run `which brew`; if it prints a path, Homebrew is on your PATH. You can also run `brew --version`.
</details>

## What's next

Session 2 uses Homebrew to install PostgreSQL 16 so you have a real database to connect to.
