const fs = require("fs");
const path = require("path");
const [source, output, glyphDir] = process.argv.slice(2);
const segmenter = new Intl.Segmenter("th", {granularity:"word"});
const parts = [0,1,2].map(i => fs.readFileSync(path.join(source,`part-${i}.txt`),"utf8"));
const pattern = /[\u0e00-\u0e7f]+/gu;
const words = new Set();
for (const part of parts) for (const run of part.match(pattern) || [])
  for (const item of segmenter.segment(run)) words.add(item.segment);
const reserved = new Set();
for (const size of [10,12,14,30]) {
  const data=fs.readFileSync(path.join(glyphDir,`base-Venus_${size}.glyphs.txt`),"utf8");
  for (const n of data.split(",")) if (n.trim()) reserved.add(Number(n));
}
const codes = new Map(), manifest = {};
let code = 0xe000;
for (const word of [...words].sort()) {
  while (reserved.has(code)) code++;
  if (code > 0xf8ff) throw Error("Private-use space exhausted");
  codes.set(word,String.fromCharCode(code));
  manifest[code.toString(16).toUpperCase()] = word;
  code++;
}
fs.mkdirSync(output,{recursive:true});
parts.forEach((part,i) => {
  const encoded=part.replace(pattern,run => [...segmenter.segment(run)]
    .map(item => codes.get(item.segment)).join(""));
  fs.writeFileSync(path.join(output,`part-${i}.txt`),encoded);
});
fs.writeFileSync(path.join(output,"word-map.json"),JSON.stringify(manifest,null,2));
console.log(`Encoded ${codes.size} Thai segments with ICU ${process.versions.icu}`);
