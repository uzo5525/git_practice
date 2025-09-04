# WSL + Git + SSH + GitHub Actions — Starter Assignment

Welcome! This repo is a **hands-on assignment** to practice the tools you just set up:

- WSL basics
- Git essentials (branching, merging, conflict resolution)
- SSH authentication with GitHub
- GitHub Actions CI (pytest)
- Good repo hygiene (.gitignore, README, issues/PRs)

---

## ✅ What you will do

1) **Clone** this template into WSL (you can start from the ZIP I sent).
2) Initialize Git and create a new **GitHub repo** (or push to your fork).
3) **Switch to SSH remote** (no tokens) and verify `ssh -T git@github.com`.
4) Implement a tiny feature in `app/hello.py` and make tests pass.
5) Create **a feature branch**, commit, push, open **PR**, merge to `main`.
6) Simulate a **merge conflict** and resolve it.
7) Add a **tag** and create a **release**.
8) Use **Issues** and project board to track tasks.
9) Prove it's working by running `scripts/checklist.sh` and attach its output to your PR.

---

## 🧪 CI (GitHub Actions)

A simple workflow is in `.github/workflows/ci.yml`. It runs `pytest` on push/PR.
Make sure your repo is public **or** Actions are enabled for your account.

---

## 📦 Project layout

```
.
├── app
│   └── hello.py
├── tests
│   └── test_hello.py
├── scripts
│   ├── wsl_info.sh
│   └── checklist.sh
├── .github
│   └── workflows
│       └── ci.yml
├── .gitignore
├── requirements.txt
└── README.md
```

---

## 📝 Turn-in checklist (put this in your PR description)

- [ ] SSH remote is set (`git remote -v` shows `git@github.com:...`)
- [ ] `ssh -T git@github.com` succeeded (paste the success line)
- [ ] CI runs passed on your PR (screenshot URL or badge)
- [ ] Merge conflict was created & resolved (link to the merge commit)
- [ ] Created one tag (e.g., `v0.1.0`) & a GitHub release (link)
- [ ] `scripts/checklist.sh` output pasted
- [ ] One Issue and one Project board used (links)

---

## 🆘 Tips

- To change remote to SSH:
  ```bash
  git remote set-url origin git@github.com:<USERNAME>/<REPO>.git
  ```

- To create a branch:
  ```bash
  git switch -c feature/greet-option
  ```

- To simulate a conflict: edit the same line on `main` and the feature branch, then merge.
