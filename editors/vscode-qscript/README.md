# QScript (Neversoft GUN)

Syntax highlighting for Neversoft's QScript, in the text form that
[GUN Modding Tools](https://github.com/anteroul/gun-modding) reads and writes
(`gun dump`, `gun qb decompile` and mod patch files). Also handles comment
toggling, bracket matching and basic auto-indent for `.q` files.

Other tools for other Neversoft games write QScript a little differently, so
their files may not be coloured fully.

The kdb+ language q uses `.q` files too. If you have an extension for it, pick
QScript with **Change Language Mode**, or add this to your workspace settings:

```json
"files.associations": { "*.q": "qscript" }
```

This is an unofficial fan project, not affiliated with or endorsed by
Activision or Neversoft.
