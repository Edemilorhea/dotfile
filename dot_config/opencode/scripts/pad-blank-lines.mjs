// Adds blank lines that dprint only preserves, never creates. Runs before `dprint fmt`
// from OpenCode (opencode.json formatter "pad-dprint") and Neovim (conform "pad_blank_lines").
//
// Usage: node pad-blank-lines.mjs <file> [--dprint]   (rewrites the file in place;
//        --dprint then runs `dprint fmt <file>` and returns its exit code)
//        node pad-blank-lines.mjs --self-test   (needs typescript resolvable from cwd)
//
// Rules (user-approved defaults, 2026-12-15):
// 1. Top-level statements get a blank line between them, except import next to import.
// 2. An object literal gets a blank line between every member when ANY member spans
//    several lines; an object whose members are all single-line is left alone.
// Leading comments/JSDoc stay with the node: the blank line goes above the comment.
// Only line breaks are inserted (in the file's own CRLF/LF); statements sharing one
// line are not split. The result is idempotent. Without a resolvable `typescript`
// package the file is left untouched (exit 0), so projects without it are unaffected.
import { spawnSync } from "node:child_process";
import { readFileSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { dirname, join, resolve } from "node:path";
import assert from "node:assert/strict";

function loadTypescript(fromPath) {
    try {
        return createRequire(fromPath)("typescript");
    } catch {
        return null;
    }
}

export function padBlankLines(ts, text, fileName) {
    const eol = text.includes("\r\n") ? "\r\n" : "\n";
    const source = ts.createSourceFile(fileName, text, ts.ScriptTarget.Latest, true);
    const lineOf = (pos) => source.getLineAndCharacterOfPosition(pos).line;
    const inserts = new Set();

    // Queues a blank line above `cur` (or above its own-line leading comment) when it sits directly below `prev`.
    const padBetween = (prev, cur) => {
        const prevEndLine = lineOf(prev.getEnd());
        const comment = (ts.getLeadingCommentRanges(text, cur.pos) ?? []).find((c) => lineOf(c.pos) > prevEndLine);
        const anchorLine = lineOf(comment ? comment.pos : cur.getStart(source));
        if (anchorLine === prevEndLine + 1) inserts.add(source.getPositionOfLineAndCharacter(anchorLine, 0));
    };

    // Rule 1: top-level statements.
    const statements = source.statements;
    for (let i = 1; i < statements.length; i++) {
        const [prev, cur] = [statements[i - 1], statements[i]];
        if (ts.isImportDeclaration(prev) && ts.isImportDeclaration(cur)) continue;
        padBetween(prev, cur);
    }

    // Rule 2: object literals with at least one multi-line member.
    const visit = (node) => {
        if (ts.isObjectLiteralExpression(node)) {
            const props = node.properties;
            const multiLine = props.some((p) => lineOf(p.getStart(source)) !== lineOf(p.getEnd()));
            if (multiLine) for (let i = 1; i < props.length; i++) padBetween(props[i - 1], props[i]);
        }
        ts.forEachChild(node, visit);
    };
    visit(source);

    // Insert from the end so earlier offsets stay valid.
    let out = text;
    for (const pos of [...inserts].sort((a, b) => b - a)) out = out.slice(0, pos) + eol + out.slice(pos);
    return out;
}

function selfTest() {
    const ts = loadTypescript(join(process.cwd(), "noop.js"));
    assert.ok(ts, "typescript must be resolvable from the current directory");
    const run = (s) => padBlankLines(ts, s, "t.ts");

    const api = [
        'import { a } from "a";',
        'import { b } from "b";',
        "const base = 1;",
        "const handled = { handleStatuses: [400, 403] };",
        "export const filingExtensionApi = {",
        "    list: (q: string) => a(q),",
        "    detail: (id: string) =>",
        "        b(id).then((r) => r),",
        "    /** JSDoc stays attached. */",
        "    candidate: (y: string) => b(y),",
        "    create: (x: string) => b(x),",
        "};",
        "",
    ].join("\n");
    const expected = [
        'import { a } from "a";',
        'import { b } from "b";',
        "",
        "const base = 1;",
        "",
        "const handled = { handleStatuses: [400, 403] };",
        "",
        "export const filingExtensionApi = {",
        "    list: (q: string) => a(q),",
        "",
        "    detail: (id: string) =>",
        "        b(id).then((r) => r),",
        "",
        "    /** JSDoc stays attached. */",
        "    candidate: (y: string) => b(y),",
        "",
        "    create: (x: string) => b(x),",
        "};",
        "",
    ].join("\n");
    assert.equal(run(api), expected);
    assert.equal(run(expected), expected, "idempotent");

    const singleLine = "f({\n    year,\n    controlNumber,\n});\n";
    assert.equal(run(singleLine), singleLine, "all-single-line object unchanged");

    const crlf = "const o = {\r\n    a: 1,\r\n    b: () =>\r\n        2,\r\n};\r\nf();\r\n";
    assert.equal(run(crlf), "const o = {\r\n    a: 1,\r\n\r\n    b: () =>\r\n        2,\r\n};\r\n\r\nf();\r\n");

    console.log("pad-blank-lines self-test passed");
}

const arg = process.argv[2];
if (arg === "--self-test") {
    selfTest();
} else if (arg) {
    const file = resolve(arg);
    const ts = loadTypescript(file);
    if (ts) {
        const text = readFileSync(file, "utf8");
        const out = padBlankLines(ts, text, file);
        if (out !== text) writeFileSync(file, out);
    }
    // OpenCode's formatter takes one command array, so `--dprint` chains `dprint fmt` here.
    // cwd = the file's folder: dprint looks for its config from cwd upward, and the
    // project config may sit below the workspace root (e.g. GHGRS src/apps/web/dprint.json).
    if (process.argv.includes("--dprint")) {
        const r = spawnSync("dprint", ["fmt", file], { stdio: "inherit", cwd: dirname(file) });
        process.exitCode = r.status ?? 1;
    }
}
