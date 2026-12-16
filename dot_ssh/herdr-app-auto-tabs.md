# How to set the name of tabs automatically

Argh, does not rename the name in the `Go to` picker

Solution: A floating mod with a timer, ask an agent to do it on Windows
https://herdr.dev/guide/

## Steps

### Clone the layout

```bash
herdr-app do layout.clone '{"name":"main","as":"my-main"}'
```

### Check the tab mods

in `layout/my-main.json`, in `content` below the `tabs` id, you see the `mod`

```json
{
    "id": "work",
    "type": "column",
    "children": [
        {
            "id": "tabs",
            "type": "block",
            "content": {
                "mod": "sheet-tabs"
            }
        }
    ]
}
```

### Clone the tab mods used

```bash
herdr-app do mod.clone '{"name":"sheet-tabs","as":"sheet-tabs-auto"}'
```

### Change the label function

Change the `label` function in the `mods/sheet-tabs-auto/main.js`

Function that rename the title with the cwd without the time (in case of task)

```bash
function label(tab, lead) {
  const prog = lead?.program?.name;
  if (tab.named && tab.name !== prog) return tab.name; // typed by the person
  const cwd = lead?.cwd;
  const home = /^(\/(home|Users)\/[^/\\]+|\/root|[A-Za-z]:[\\/]Users[\\/][^\\/]+)[\\/]*$/.test(cwd ?? "");
  const dir = cwd && (home ? "~" : cwd.split(/[\\/]+/).filter(Boolean).pop());
  const base = (dir && (dir.replace(/^\d{8}-\d{4}-/, "") || dir)) || cwd || prog || "Terminal";
  if (!lead?.program?.agent) return base;
  const live = clean(lead.title);
  const path = /^[~/]|^[A-Za-z]:\\/.test((lead.title ?? "").replace(/^[^\p{L}\p{N}~/]+/u, ""));
  const telling = live && live !== lead.terminal && live !== prog && !path && !live.includes("@") && live.toLowerCase() !== lead.program.key;
  return telling ? live : base;
}
```

### Check the mods

```bash
herdr-app check ~/.config/herdr-app/mods/sheet-tabs-auto
```

### Change the new mod in the layout

in `layout/my-main.json`

```json
{
    "id": "work",
    "type": "column",
    "children": [
        {
            "id": "tabs",
            "type": "block",
            "content": {
                "mod": "sheet-tabs-auto"
            }
        }
    ]
}
```

### Switch the layout

```bash
herdr-app do layout.switch '{"name":"my-main"}'
```

```bash
herdr-app status
```

should show under floats
