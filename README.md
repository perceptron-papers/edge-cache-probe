# Edge cache probe

A tiny Floo app whose origin renders carry a counter and a timestamp, with three paths listed in [[edge.cache]] blocks, so edge cache hits, misses, privacy rules, and deploy clears are provable from response bodies alone.

The code behind the Perceptron Papers paper [Edge cache probe](https://perceptronpapers.com/posts/edge-cache-probe), published here automatically when an editor approved the submission. What is in this repo is the validated tree from the submitted archive, not the raw archive: the exact files the desk's validation extracted, scanned and hashed.

- Article: https://perceptronpapers.com/posts/edge-cache-probe
- Runs on: Node 22, Floo (hosted deploy, edge cache)
- Perceptron submission 1ed445b7-ca4f-49a6-8c5b-aef08807bb6e (marker line: repo publishing checks for it, do not remove)

## Validation

Archive code.zip, sha256 be046730180781f1..., validated 2026-12-09T04:06:55.998Z. 7 files in the validated tree.

- extract: passed. 7 files extracted under the size and path guards; 0 entries excluded.
- secret scan: passed. No known secret patterns or secret-bearing filenames in the extracted files.
- structure: passed. package.json found (perceptron-edge-cache); scripts: start.
- build smoke: skipped. Submitted code is never executed in the web service. Install, build and run checks belong to a sandbox runner, which is not wired in yet.

## Run it

This is a Node project. Install its dependencies, then use its declared scripts: `npm run start`.
