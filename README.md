# Aurral for Home Assistant

A Home Assistant app (add-on) repository that packages
[Aurral](https://github.com/lklynet/aurral). This is an unofficial package.

## Install
In Home Assistant, open the app store, choose *Repositories* in the top-right
menu, add this repository's GitHub URL, then install **Aurral**.

## Updates
A GitHub Actions workflow checks daily for a new stable Aurral release, test
builds it and commits the new version. For your own packaging fixes, raise
`version` in `aurral/config.yaml` with a suffix, such as `3.5.2-1`.

Requires Home Assistant OS or Supervised. See `aurral/DOCS.md` for setup.
