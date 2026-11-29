import { existsSync, readFileSync } from "node:fs";
import { execSync } from "node:child_process";
import path from "node:path";

const required = [
  "WORKFLOW.md",
  "instruction.md",
  "execution.md",
  ".cursor/rules/karpathy-guidelines.mdc",
  ".agents/skills/karpathy-guidelines/SKILL.md",
  ".agents/skills/ponytail/SKILL.md",
  ".agents/skills/ponytail-review/SKILL.md",
  ".agents/skills/ponytail-audit/SKILL.md",
  ".agents/skills/ponytail-debt/SKILL.md",
  ".agents/skills/ponytail-gain/SKILL.md",
  ".agents/skills/ponytail-help/SKILL.md",
  "gsd-core",
  "gsd-core/README.md",
  "gsd-core/skills/gsd-onboard/SKILL.md",
  "gsd-core/skills/gsd-help/SKILL.md",
];

const missing = required.filter((filePath) => !existsSync(path.resolve(filePath)));

if (missing.length > 0) {
  console.error("Missing required setup files:");
  for (const filePath of missing) {
    console.error(` - ${filePath}`);
  }
  process.exit(1);
}

const keyFiles = [
  ".agents/skills/karpathy-guidelines/SKILL.md",
  ".agents/skills/ponytail/SKILL.md",
  "gsd-core/skills/gsd-onboard/SKILL.md",
];

for (const filePath of keyFiles) {
  const content = readFileSync(path.resolve(filePath), "utf8");
  if (!content.trim()) {
    console.error(`File exists but is empty: ${filePath}`);
    process.exit(1);
  }
}

const gsdCommit = execSync("git -C gsd-core rev-parse --short HEAD", {
  encoding: "utf8",
}).trim();

console.log("Skill setup verified.");
console.log(`gsd-core revision: ${gsdCommit}`);
