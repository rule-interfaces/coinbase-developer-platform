# Notice

`openapi.yaml` in this folder is Coinbase's description of the Coinbase Developer Platform API, copied unchanged from
https://github.com/coinbase/cdp-sdk, where it has the same name on `main`. The weekly update (`.github/workflows/update.yml`) copies it again, from the address
in `source.json`, so the history of the file says when its copy was made.
It is licensed under the MIT License, Copyright (c) 2025 Coinbase, the text of which is in `LICENSE`, unchanged from
`LICENSE.md` there; the update stops when that text changes.

## Corrections

The generator reads the description with the corrections of `profile.json`. They state `x-lists` on the calls whose
reply is a page, which names them `list`. No correction changes what is sent or read.

## Authentication

The tokens are written as Coinbase's own SDKs in the same repository write them (`python/cdp/auth`), which also say
which requests carry the wallet token.
