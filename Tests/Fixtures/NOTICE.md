# Notice

`openapi.yaml` in this folder is Coinbase's description of the Coinbase Developer Platform API, copied from
https://github.com/coinbase/cdp-sdk at commit `91e48a6f775d14d0f45292583829e39b59596c21` (committed 16 December 2026),
where it has the same name. It was copied on 28 December 2026; it was then the newest version there.
It is licensed under the MIT License, Copyright (c) 2025 Coinbase, the text of which is in `LICENSE`, unchanged from
that commit (there `LICENSE.md`).

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. They state `x-lists` on the calls whose
reply is a page, which names them `list`. No correction changes what is sent or read.

## Authentication

The tokens are written as Coinbase's own SDKs in the same repository write them (`python/cdp/auth`), which also say
which requests carry the wallet token.
