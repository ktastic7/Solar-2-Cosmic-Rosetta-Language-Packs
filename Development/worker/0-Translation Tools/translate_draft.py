import ctypes
import json
import os
import re
import sys
import threading
import time
from pathlib import Path
from ctypes import wintypes

ctypes.windll.kernel32.GetCurrentProcess.restype = wintypes.HANDLE
ctypes.windll.kernel32.SetPriorityClass.argtypes = [wintypes.HANDLE, wintypes.DWORD]
ctypes.windll.kernel32.SetProcessAffinityMask.argtypes = [wintypes.HANDLE, ctypes.c_size_t]
ctypes.windll.psapi.GetProcessMemoryInfo.argtypes = [
    wintypes.HANDLE, ctypes.c_void_p, wintypes.DWORD]

for key in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[key] = "1"

class MemoryStatus(ctypes.Structure):
    _fields_ = [("length", ctypes.c_ulong), ("load", ctypes.c_ulong),
                ("total", ctypes.c_ulonglong), ("free", ctypes.c_ulonglong),
                ("total_page", ctypes.c_ulonglong), ("free_page", ctypes.c_ulonglong),
                ("total_virtual", ctypes.c_ulonglong), ("free_virtual", ctypes.c_ulonglong),
                ("extended", ctypes.c_ulonglong)]

class ProcessMemory(ctypes.Structure):
    _fields_ = [("size", ctypes.c_ulong), ("faults", ctypes.c_ulong),
                ("peak", ctypes.c_size_t), ("working", ctypes.c_size_t)] + [
                (n, ctypes.c_size_t) for n in ("peakpaged", "paged", "peaknonpaged",
                "nonpaged", "pagefile", "peakpagefile")]

def guard():
    while True:
        status = MemoryStatus()
        status.length = ctypes.sizeof(status)
        process = ProcessMemory()
        process.size = ctypes.sizeof(process)
        ok1 = ctypes.windll.kernel32.GlobalMemoryStatusEx(ctypes.byref(status))
        ok2 = ctypes.windll.psapi.GetProcessMemoryInfo(
            ctypes.windll.kernel32.GetCurrentProcess(), ctypes.byref(process), process.size)
        if not ok1 or not ok2:
            print("Memory monitoring failed. Stopping.", flush=True)
            os._exit(76)
        if status.free < 1536 * 1024**2 or process.working > 2560 * 1024**2:
            print("Memory guard stopped translation. Checkpoint retained.", flush=True)
            os._exit(75)
        time.sleep(2)

def main():
    model, baseline, out, target = map(str, sys.argv[1:5])
    ctypes.windll.kernel32.SetPriorityClass(ctypes.windll.kernel32.GetCurrentProcess(), 0x4000)
    ctypes.windll.kernel32.SetProcessAffinityMask(
        ctypes.windll.kernel32.GetCurrentProcess(), ctypes.c_size_t(3))
    threading.Thread(target=guard, daemon=True).start()
    import ctranslate2
    import sentencepiece
    sp = sentencepiece.SentencePieceProcessor(model_file=str(Path(model) / "sentencepiece.bpe.model"))
    translator = ctranslate2.Translator(model, device="cpu", compute_type="int8",
                                          inter_threads=1, intra_threads=2)
    rows = []
    for line in Path(baseline).read_text(encoding="utf-8-sig").splitlines():
        if not line.startswith("//") and ":" in line:
            rows.append(line.split(":", 1)[1].strip())
    checkpoint = Path(out)
    done = json.loads(checkpoint.read_text(encoding="utf-8")) if checkpoint.exists() else {}
    special = re.compile(r"(\{[^}]+\}|<[^>]+>|\\n)")
    def translate_span(span):
        if not any(c.isalpha() for c in span):
            return span
        left = span[:len(span) - len(span.lstrip())]
        right = span[len(span.rstrip()):]
        text = span.strip()
        tokens = ["eng_Latn"] + sp.encode(text, out_type=str) + ["</s>"]
        result = translator.translate_batch([tokens], target_prefix=[[target]],
                    beam_size=1, max_decoding_length=256, max_input_length=512)[0]
        pieces = result.hypotheses[0]
        if pieces and pieces[0] == target:
            pieces = pieces[1:]
        return left + sp.decode(pieces) + right
    for i, text in enumerate(rows):
        if str(i) in done:
            continue
        done[str(i)] = "".join(p if special.fullmatch(p) else translate_span(p)
                                for p in special.split(text))
        if i % 10 == 0 or i == len(rows) - 1:
            tmp = checkpoint.with_suffix(".tmp")
            tmp.write_text(json.dumps(done, ensure_ascii=False), encoding="utf-8")
            tmp.replace(checkpoint)
            print(f"{target} {i + 1}/{len(rows)}", flush=True)
    print("Complete", flush=True)

if __name__ == "__main__":
    main()
