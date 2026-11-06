#!/usr/bin/env python3
"""Robust Mathematica .nb cell dumper.

Builds a full AST with a proper tokenizer/parser (strings, comments, rules,
nested brackets), then walks for every Cell[...] and prints:
    ===== cell <N> [<style>] =====
    <all string content concatenated>
"""
import sys
from collections import Counter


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


def tokenize(s):
    toks = []
    i, n = 0, len(s)
    while i < n:
        c = s[i]
        if c in " \t\r\n":
            i += 1
            continue
        if c == "\\" and i + 1 < n and s[i + 1] in "\r\n":
            if s[i + 1] == "\r" and i + 2 < n and s[i + 2] == "\n":
                i += 3
            else:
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
            toks.append(("str", "".join(buf)))
            i = j
            continue
        if s.startswith(":>", i):
            toks.append(("op", ":>"))
            i += 2
            continue
        if s.startswith("->", i):
            toks.append(("op", "->"))
            i += 2
            continue
        if c in "[]{}()":
            toks.append(("op", c))
            i += 1
            continue
        if c == ",":
            toks.append(("op", ","))
            i += 1
            continue
        j = i
        while j < n and s[j] not in " \t\r\n[],{}()\"":
            if s.startswith("->", j) or s.startswith(":>", j):
                break
            j += 1
        if j == i:
            j += 1
        toks.append(("other", s[i:j]))
        i = j
    return toks


class Parser:
    def __init__(self, toks):
        self.t = toks
        self.i = 0

    def peek(self):
        return self.t[self.i] if self.i < len(self.t) else ("eof", "")

    def parse(self):
        return self.parse_expr()

    def parse_expr(self):
        if self.i >= len(self.t):
            return ("other", "")
        kind, val = self.t[self.i]
        if kind == "str":
            self.i += 1
            return ("str", val)
        if kind == "op":
            if val == "{":
                return self.parse_list()
            if val == "(":
                return self.parse_paren()
            self.i += 1
            return ("other", val)
        # 'other' possibly followed by '[' => compound
        head = val
        self.i += 1
        if self.i < len(self.t) and self.t[self.i] == ("op", "["):
            self.i += 1
            args = []
            if self.i < len(self.t) and self.t[self.i] == ("op", "]"):
                self.i += 1
                return ("comp", head, args)
            while self.i < len(self.t):
                if self.t[self.i] == ("op", "]"):
                    self.i += 1
                    break
                arg = self.parse_expr()
                # rule?
                if self.i < len(self.t) and self.t[self.i][0] == "op" and self.t[self.i][1] in ("->", ":>"):
                    op = self.t[self.i][1]
                    self.i += 1
                    rhs = self.parse_expr()
                    arg = ("rule", op, arg, rhs)
                args.append(arg)
                if self.i < len(self.t) and self.t[self.i] == ("op", ","):
                    self.i += 1
                    continue
                if self.i < len(self.t) and self.t[self.i] == ("op", "]"):
                    self.i += 1
                    break
            return ("comp", head, args)
        return ("other", head)

    def parse_list(self):
        # consume '{'
        self.i += 1
        items = []
        if self.i < len(self.t) and self.t[self.i] == ("op", "}"):
            self.i += 1
            return ("list", items)
        while self.i < len(self.t):
            if self.t[self.i] == ("op", "}"):
                self.i += 1
                break
            item = self.parse_expr()
            if self.i < len(self.t) and self.t[self.i][0] == "op" and self.t[self.i][1] in ("->", ":>"):
                op = self.t[self.i][1]
                self.i += 1
                rhs = self.parse_expr()
                item = ("rule", op, item, rhs)
            items.append(item)
            if self.i < len(self.t) and self.t[self.i] == ("op", ","):
                self.i += 1
                continue
            if self.i < len(self.t) and self.t[self.i] == ("op", "}"):
                self.i += 1
                break
        return ("list", items)

    def parse_paren(self):
        self.i += 1
        inner = self.parse_expr()
        if self.i < len(self.t) and self.t[self.i] == ("op", ")"):
            self.i += 1
        return inner


def walk_cells(node, out):
    if isinstance(node, tuple):
        if node[0] == "comp":
            if node[1] == "Cell":
                out.append(node)
            for a in node[2]:
                walk_cells(a, out)
        elif node[0] == "list":
            for a in node[1]:
                walk_cells(a, out)
        elif node[0] == "rule":
            walk_cells(node[2], out)
            walk_cells(node[3], out)


def strings_of(node, acc):
    if isinstance(node, tuple):
        if node[0] == "str":
            acc.append(node[1])
        elif node[0] == "comp":
            for a in node[2]:
                strings_of(a, acc)
        elif node[0] == "list":
            for a in node[1]:
                strings_of(a, acc)
        elif node[0] == "rule":
            strings_of(node[2], acc)
            strings_of(node[3], acc)


def cell_style(cell):
    args = cell[2]
    # style is the first string directly in args (usually args[1])
    if len(args) >= 2 and isinstance(args[1], tuple) and args[1][0] == "str":
        return args[1][1]
    for a in args:
        if isinstance(a, tuple) and a[0] == "str":
            return a[1]
    return "unknown"


def is_content_cell(cell):
    # skip the outer Cell that wraps a CellGroupData (its first arg is a CellGroupData comp)
    args = cell[2]
    if args and isinstance(args[0], tuple) and args[0][0] == "comp" and args[0][1] == "CellGroupData":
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
    txt = txt.replace("\\[IndentingNewLine]", "\n")
    txt = txt.replace("\\n", " ")
    return txt


def main():
    path = sys.argv[1]
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        s = f.read()
    s = strip_comments(s)
    toks = tokenize(s)
    p = Parser(toks)
    tree = p.parse()
    cells = []
    walk_cells(tree, cells)
    content = [c for c in cells if is_content_cell(c)]

    mode = sys.argv[2] if len(sys.argv) > 2 else "all"
    if mode == "styles":
        c = Counter(cell_style(x) for x in content)
        for style, n in c.most_common():
            print(f"{n:5d}  {style}")
        return

    print(f"# {path}  ({len(content)} content cells)")
    for k, c in enumerate(content, 1):
        style = cell_style(c)
        txt = cell_text(c)
        if mode == "outline":
            preview = txt if len(txt) <= 160 else txt[:160] + " ..."
            print(f"{k:4d} [{style}] {preview}")
        else:
            print(f"\n===== cell {k} / {len(content)}  [{style}] =====")
            print(txt)


if __name__ == "__main__":
    main()
