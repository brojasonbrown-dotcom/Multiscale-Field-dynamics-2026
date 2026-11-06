#!/usr/bin/env python3
"""
Minimal Mathematica .nb cell extractor (no Wolfram kernel, no third-party deps).
Read-only. Usage:
    python extract_nb.py <notebook.nb>            # outline: index, style, preview
    python extract_nb.py <notebook.nb> --cell N    # full text of cell N (1-based)
    python extract_nb.py <notebook.nb> --styles    # style histogram
"""
import sys

DELIMS = "[]{}()"


def tokenize(s):
    i, n = 0, len(s)
    while i < n:
        c = s[i]
        if c in " \t\r\n":
            i += 1
            continue
        # backslash-newline line continuation (outside strings)
        if c == "\\" and i + 1 < n and s[i + 1] in "\r\n":
            if s[i + 1] == "\r" and i + 2 < n and s[i + 2] == "\n":
                i += 3
            else:
                i += 2
            continue
        # Rule arrow as its own token
        if c == "-" and i + 1 < n and s[i + 1] == ">":
            yield ("op", "->")
            i += 2
            continue
        if c == '"':
            j = i + 1
            buf = []
            while j < n:
                if s[j] == "\\" and j + 1 < n:
                    nxt = s[j + 1]
                    if nxt in "<>":
                        j += 2
                        continue
                    if nxt == "[":
                        buf.append("\\[")
                        j += 2
                        continue
                    if nxt == "\\":
                        buf.append("\\")
                        j += 2
                        continue
                    if nxt == '"':
                        buf.append('"')
                        j += 2
                        continue
                    if nxt == "\r" and j + 2 < n and s[j + 2] == "\n":
                        buf.append("\n")
                        j += 3
                        continue
                    if nxt == "\n":
                        buf.append("\n")
                        j += 2
                        continue
                    buf.append(nxt)
                    j += 2
                    continue
                if s[j] == '"':
                    j += 1
                    break
                buf.append(s[j])
                j += 1
            yield ("str", "".join(buf))
            i = j
            continue
        if c in DELIMS or c == ",":
            yield ("op", c)
            i += 1
            continue
        j = i
        while j < n and s[j] not in " \t\r\n[],{}()\"":
            # don't swallow a Rule arrow at the end of a symbol
            if s[j] == "-" and j + 1 < n and s[j + 1] == ">":
                break
            j += 1
        if j == i:
            j += 1
        yield ("other", s[i:j])
        i = j


def parse(tokens, i):
    t = tokens[i]
    kind, val = t
    if kind == "str":
        return ("str", val), i + 1
    if kind == "op":
        if val == "{":
            i += 1
            items = []
            if i < len(tokens) and tokens[i][1] == "}":
                return ("list", items), i + 1
            while i < len(tokens):
                item, i = parse(tokens, i)
                if i < len(tokens) and tokens[i] == ("op", "->"):
                    rhs, i = parse(tokens, i + 1)
                    item = ("rule", item, rhs)
                items.append(item)
                if i < len(tokens) and tokens[i][1] == ",":
                    i += 1
                    continue
                if i < len(tokens) and tokens[i][1] == "}":
                    i += 1
                    break
                break
            return ("list", items), i
        if val == "(":
            i += 1
            inner, i = parse(tokens, i)
            if i < len(tokens) and tokens[i][1] == ")":
                i += 1
            return inner, i
        return ("other", val), i + 1
    if i + 1 < len(tokens) and tokens[i + 1] == ("op", "["):
        head = val
        i += 2
        args = []
        if i < len(tokens) and tokens[i][1] == "]":
            return ("comp", head, args), i + 1
        while i < len(tokens):
            arg, i = parse(tokens, i)
            if i < len(tokens) and tokens[i] == ("op", "->"):
                rhs, i = parse(tokens, i + 1)
                arg = ("rule", arg, rhs)
            args.append(arg)
            if i < len(tokens) and tokens[i][1] == ",":
                i += 1
                continue
            if i < len(tokens) and tokens[i][1] == "]":
                i += 1
                break
            break
        return ("comp", head, args), i
    return ("other", val), i + 1


def strip_comments(s):
    out = []
    i, n = 0, len(s)
    in_str = False
    while i < n:
        c = s[i]
        if in_str:
            out.append(c)
            if c == "\\" and i + 1 < n:
                out.append(s[i + 1])
                i += 2
                continue
            if c == '"':
                in_str = False
            i += 1
            continue
        if c == '"':
            in_str = True
            out.append(c)
            i += 1
            continue
        if c == "(" and i + 1 < n and s[i + 1] == "*":
            depth = 1
            i += 2
            while i < n and depth > 0:
                if s[i] == "(" and i + 1 < n and s[i + 1] == "*":
                    depth += 1
                    i += 2
                    continue
                if s[i] == "*" and i + 1 < n and s[i + 1] == ")":
                    depth -= 1
                    i += 2
                    continue
                i += 1
            continue
        out.append(c)
        i += 1
    return "".join(out)


def build_tree(path):
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        s = f.read()
    s = strip_comments(s)
    tokens = list(tokenize(s))
    if not tokens:
        return ("other", "")
    tree, i = parse(tokens, 0)
    return tree


def walk(node, out):
    if isinstance(node, tuple):
        if node[0] == "comp":
            if node[1] == "Cell":
                out.append(node)
            for a in node[2]:
                walk(a, out)
        elif node[0] == "list":
            for a in node[1]:
                walk(a, out)


def strings_of(node, acc):
    if isinstance(node, tuple):
        if node[0] == "str":
            acc.append(node[1])
        elif node[0] in ("comp", "list"):
            for a in node[2 if node[0] == "comp" else 1]:
                strings_of(a, acc)
        elif node[0] == "rule":
            strings_of(node[1], acc)
            strings_of(node[2], acc)


def cell_style(cell):
    args = cell[2]
    if len(args) >= 2 and isinstance(args[1], tuple) and args[1][0] == "str":
        return args[1][1]
    for a in args[1:]:
        if isinstance(a, tuple) and a[0] == "str":
            return a[1]
    return "unknown"


def cell_is_real(cell):
    args = cell[2]
    if not args:
        return False
    first = args[0]
    if isinstance(first, tuple) and first[0] == "comp" and first[1] == "CellGroupData":
        return False
    return True


def cell_text(cell):
    acc = []
    if cell[2]:
        strings_of(cell[2][0], acc)
    txt = "".join(acc)
    txt = txt.replace("\\(", "").replace("\\)", "")
    txt = txt.replace("\\[Bullet]", " - ")
    txt = txt.replace("\\[LongDash]", " -- ")
    txt = txt.replace("\\n", " ")
    return txt.strip()


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    path = sys.argv[1]
    tree = build_tree(path)
    cells = []
    walk(tree, cells)
    cells = [c for c in cells if cell_is_real(c)]

    mode = "outline"
    if "--cell" in sys.argv:
        mode = "cell"
        idx = int(sys.argv[sys.argv.index("--cell") + 1])
    elif "--styles" in sys.argv:
        mode = "styles"

    if mode == "styles":
        from collections import Counter
        c = Counter(cell_style(x) for x in cells)
        for style, n in c.most_common():
            print(f"{n:5d}  {style}")
        return

    if mode == "cell":
        if not (1 <= idx <= len(cells)):
            print(f"no cell {idx} (have {len(cells)})")
            sys.exit(1)
        print(f"### cell {idx} / {len(cells)}  [{cell_style(cells[idx-1])}]")
        print(cell_text(cells[idx - 1]))
        return

    print(f"# {path}  ({len(cells)} cells)")
    for k, c in enumerate(cells, 1):
        style = cell_style(c)
        txt = cell_text(c)
        preview = txt if len(txt) <= 200 else txt[:200] + " ..."
        print(f"{k:4d} [{style}] {preview}")


if __name__ == "__main__":
    main()
