# yg

The command line for [yourglobal.store](https://yourglobal.store). yg keeps a store as files: its settings,
pages, sections, products, markets and policies, in YAML you can keep in git. Edit a file, see what the edit
would change, preview it on the shop, and propose it. A person approves the change in the dashboard, or yg
applies it when its sign-in allows that. Every change can be undone.

This repository holds yg's releases. The source is not public.

## Install

Linux and macOS:

```sh
curl -fsSL https://github.com/yourglobal-store/yg/releases/latest/download/install.sh | sh
```

This installs yg to `~/.local/bin` after checking the download against the release's `SHA256SUMS`. Set
`YG_INSTALL_DIR` to install elsewhere and `YG_VERSION` to pin a version.

Or download the archive for your platform from [Releases](https://github.com/yourglobal-store/yg/releases):
`yg_linux_amd64`, `yg_linux_arm64`, `yg_darwin_amd64`, `yg_darwin_arm64` (`.tar.gz`) or `yg_windows_amd64`
(`.zip`). On macOS the binaries are not notarized yet: a copy downloaded with a browser needs
`xattr -d com.apple.quarantine yg` before it runs. The install script does not.

## Check a download

`SHA256SUMS` lists every file of a release, and `SHA256SUMS.sig` is its ML-DSA-65 signature, made with the key
in [`yg-release.pub`](yg-release.pub). With OpenSSL 3.5 or later:

```sh
openssl pkeyutl -verify -pubin -inkey yg-release.pub -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig
sha256sum --check --ignore-missing SHA256SUMS
```

## First run

```sh
yg login                                    # approve yg once, in your browser
yg export --store <store-id> blueprint      # the store, as files
$EDITOR blueprint/sections/home/hero.yaml
yg plan blueprint                           # what the edit would change; exits 2 when something would
yg preview blueprint                        # see it on the shop; nothing goes live
yg apply blueprint                          # propose it; you approve it in the dashboard
```

In CI, set `YG_TOKEN` instead of running `yg login`: the secret of an app registered for the store under
Settings › API keys in the dashboard, with "Apply changes" ticked when CI is to put its changes live.

## Commands

```text
yg — a yourglobal.store store as files: export it, plan a change, propose it.

Usage:
  yg <command> [arguments]

Commands:
  login    sign in to a platform, as a connection you approve in the panel
  logout   end the sign-in and the connection behind it
  whoami   who yg is signed in as, and the stores it can act for
  export   write a store's blueprint into a directory
  plan     what the files would change in the store; writes nothing
  apply    propose the plan as a change, then apply it (yg login --apply) or wait for a person
  change   apply a change already proposed, with a sign-in that may
  preview  a link to the shop as it would look with the files applied
  status   drift between the files, the store and the last sync
  show     print the blueprint a directory describes, as JSON
  asset    upload an image and print the reference a block uses
  kits     the store kits a new store can start from, and their questions
  store    make a store from a kit
  domain   put a store on a domain and see what DNS it needs
  purchasing what is running low, the purchase orders, and drafting them; never sending one
  app      run an app's pipeline on this machine, or write its typed client
  version  print yg's version

A first run:
  yg login --cp https://dashboard.yourglobal.store      approve yg once, in your browser
  yg export --store <store-id> blueprint     the store, as files
  $EDITOR blueprint/sections/home/hero.yaml
  yg plan blueprint                          what the edit would change
  yg preview blueprint                       see it on the shop; nothing goes live
  yg apply blueprint                         propose it; you approve it in the panel,
                                             or yg applies it after "yg login --apply"

Run "yg help <command>" for a command's flags and examples.
```

## Support

Questions and problems: [yourglobal.store/contact](https://yourglobal.store/contact).

yg 0.1.0. See [LICENSE](LICENSE) for the terms.
