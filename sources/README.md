# Twin source submodules

Both folders are checkouts of
[Earth-Innovation-Hub/digital-twins](https://github.com/Earth-Innovation-Hub/digital-twins)
with **sparse-checkout** so only one pack is present:

| folder | sparse path | role |
|---|---|---|
| `boat/` | `otter/` | Heron ASV digital twin (Tempe) |
| `xudrone/` | `udrone/` | CoRAL aquatic twin (otter_k + xudrone on Kiwanis) |

From the CoRAL repo root:

```bash
./scripts/init-submodules.sh
```
