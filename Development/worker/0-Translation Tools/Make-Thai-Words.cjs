const fs = require("fs");
const path = require("path");
const source = process.argv[2];
const output = process.argv[3];
const segmenter = new Intl.Segmenter("th", { granularity: "word" });
const words = new Set();
for (let i = 0; i < 3; i++) {
  const text = fs.readFileSync(path.join(source, `part-${i}.txt`), "utf8");
  for (const run of text.match(/[\u0e00-\u0e7f]+/g) || []) {
    for (const item of segmenter.segment(run)) words.add(item.segment);
  }
}
fs.writeFileSync(output, JSON.stringify([...words].sort((a,b) => b.length-a.length)));
console.log(`Thai segments: ${words.size}; ICU ${process.versions.icu}`);
