# yg

Configuration as code for [yourglobal.store](https://yourglobal.store).

yg exports a store as YAML files: settings, pages, sections, products, markets and policies. Keep them in git,
edit them, and ship the change the way you ship code:

- `yg plan` shows what the change would do to the live store.
- `yg preview` gives a link to the storefront with the change applied. Nothing goes live.
- `yg apply` proposes the change. It goes live once someone approves it in the dashboard, or straight away
  if you signed in with `yg login --apply`.

Every applied change can be undone.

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

For hardened private networks, DMZs, and OT environments, each release also publishes a minimal standalone
outbound tunnel daemon (`yg-connector_<os>_<arch>`) containing only the `yg-tunnel/1` connector client:

```sh
curl -fsSL https://github.com/yourglobal-store/yg/releases/latest/download/install.sh | YG_BIN=yg-connector sh
```

## Verify a download

`SHA256SUMS` lists every file of a release, and `SHA256SUMS.sig` is its ML-DSA-65 signature, made with the key
in [`yg-release.pub`](yg-release.pub). With OpenSSL 3.5 or later:

```sh
openssl pkeyutl -verify -pubin -inkey yg-release.pub -rawin -in SHA256SUMS -sigfile SHA256SUMS.sig
sha256sum --check --ignore-missing SHA256SUMS
```

## First run

```sh
yg login                                    # approve yg once, in your browser
yg export --store <store-id> blueprint      # export the store as YAML files
$EDITOR blueprint/sections/home/hero.yaml
yg plan blueprint                           # show the changes; exits 2 when there are any
yg preview blueprint                        # see it on the storefront; nothing goes live
yg apply blueprint                          # propose it, then approve it in the dashboard
```

In CI, set `YG_TOKEN` instead of running `yg login`. Create the token in the dashboard under Settings › API
keys, and tick "Apply changes" if CI should put changes live without approval.

## Commands

```text
yg — configuration as code for yourglobal.store.

Usage:
  yg <command> [arguments]

Commands:
  login       sign in, as a connection you approve in the dashboard
  logout      end the sign-in and the connection behind it
  whoami      who yg is signed in as, and the stores it can act for
  export      write a store's blueprint into a directory
  plan        what the files would change in the store; writes nothing
  apply       propose the plan as a change; it goes live once approved
  change      apply a change that was already proposed (needs apply permission)
  preview     a link to the storefront as it would look with the files applied
  status      drift between the files, the store and the last sync
  show        print the blueprint a directory describes, as JSON
  asset       upload an image and print the reference a block uses
  kits        the store kits a new store can start from, and their questions
  store       make a store from a kit or from a blueprint directory
  domain      put a store on a domain and see what DNS it needs
  sender      who a store's mail is from, and whether its own mail comes from there
  purchasing  low stock and purchase orders; drafts orders but never sends one
  app         run an app's pipeline on this machine, or write its typed client
  project     tables, an API and code of your own: run it here, deploy it
  version     print yg's version

A first run:
  yg login --cp https://dashboard.yourglobal.store      approve yg once, in your browser
  yg export --store <store-id> blueprint     export the store as YAML files
  $EDITOR blueprint/sections/home/hero.yaml
  yg plan blueprint                          show what the edit would change
  yg preview blueprint                       see it on the storefront; nothing goes live
  yg apply blueprint                         propose it, then approve it in the dashboard
                                             (or sign in with "yg login --apply" to skip that)

Run "yg help <command>" for a command's flags and examples.
```

## Support

Questions or problems: [yourglobal.store/contact](https://yourglobal.store/contact).

yg 0.9.0. See [LICENSE](LICENSE) for the terms.
