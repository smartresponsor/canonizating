# Owner-pack quality

`QUALITY=1 bash .gate/gate.sh .` runs the standard gate plus PHP syntax
validation of every tracked PHP file in the checkout. It needs Git and PHP CLI;
it does not execute the PHP files or modify the worktree. The PowerShell quality
entry point delegates to the same Bash runner.

Canonization contains policy and tooling, not an application `src/` tree.
The legacy PHPStan/Rector configurations and individual wrappers are retained
for compatibility, but the owner-pack gate does not run them. This does not
change the separate Gating repository or its analyzer configuration.
