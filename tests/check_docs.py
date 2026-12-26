#!/usr/bin/env python3
"""Checks that internal Markdown links resolve and every declared member has an API entry."""
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
errors = []


def anchors(path):
    text = re.sub(r"```.*?```", "", path.read_text(), flags=re.S)
    return {re.sub(r"[^\w\- ]", "", h).strip().lower().replace(" ", "-")
            for h in re.findall(r"^#+ (.*)$", text, re.M)}


pages = [*root.glob("*.md"), *root.glob("docs/**/*.md")]
links = 0
for page in pages:
    text = re.sub(r"```.*?```|`[^`\n]*`", "", page.read_text(), flags=re.S)
    for link in re.findall(r"\]\(([^)\s]+)\)", text):
        if link.startswith("http"):
            continue
        links += 1
        file, _, anchor = link.partition("#")
        target = (page.parent / file).resolve() if file else page
        if not target.exists():
            errors.append(f"{page.relative_to(root)}: missing {link}")
        elif anchor and anchor not in anchors(target):
            errors.append(f"{page.relative_to(root)}: missing anchor {link}")

member = re.compile(r"^(?:@export\S*(?:\([^)]*\))?\s+)?(?:static\s+)?(?:func|var|const|signal|enum)\s+(\w+)")
count = 0
for script in [root / "plugin.gd", *root.glob("src/**/*.gd")]:
    source = script.read_text()
    found = re.search(r"^class_name (\w+)", source, re.M)
    name = found.group(1) if found else {"plugin.gd": "HeadRigPlugin", "head_rig_inspector.gd": "HeadRigInspector"}[script.name]
    page = root / "docs/api/classes" / f"{name}.md"
    if not page.exists():
        errors.append(f"no API page for {name}")
        continue
    documented = set(re.findall(r"^## (\w+)$", page.read_text(), re.M))
    declared = {m.group(1) for line in source.splitlines() if (m := member.match(line))}
    count += len(declared)
    errors += [f"{name}.{m}: not documented" for m in sorted(declared - documented)]
    errors += [f"{name}.{m}: documented but not in source" for m in sorted(documented - declared)]

print(f"{len(pages)} pages, {links} links, {count} members checked, {len(errors)} problems")
print("\n".join(errors))
sys.exit(1 if errors else 0)
