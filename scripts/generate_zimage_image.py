#!/usr/bin/env python3
"""Generate one local image with Z-Image or Z-Image-Turbo."""

from __future__ import annotations

import argparse
import os
import sys
import time
from pathlib import Path

import torch


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser()
    p.add_argument("--prompt", required=True, help="Text prompt")
    p.add_argument("--model", choices=["turbo", "base"], default="turbo")
    p.add_argument("--output", required=True, help="Absolute or relative output image path")
    p.add_argument("--height", type=int, default=512)
    p.add_argument("--width", type=int, default=512)
    p.add_argument("--steps", type=int, default=None)
    p.add_argument("--guidance-scale", type=float, default=None)
    p.add_argument("--seed", type=int, default=42)
    p.add_argument("--zimage-root", default=os.path.expanduser("~/.local/zimage-local/Z-Image"))
    return p.parse_args()


def pick_device() -> str:
    if torch.cuda.is_available():
        return "cuda"
    if torch.backends.mps.is_available():
        return "mps"
    return "cpu"


def pick_dtype(device: str) -> torch.dtype:
    if device == "cuda":
        return torch.bfloat16
    if device == "mps":
        return torch.float16
    return torch.float32


def main() -> int:
    args = parse_args()
    zroot = Path(args.zimage_root).resolve()
    src = zroot / "src"
    if not src.exists():
        print(f"[error] Z-Image src not found: {src}", file=sys.stderr)
        return 2

    sys.path.insert(0, str(src))
    from utils import ensure_model_weights, load_from_local_dir, set_attention_backend  # noqa: E402
    from zimage import generate  # noqa: E402

    model_name = "Z-Image-Turbo" if args.model == "turbo" else "Z-Image"
    repo_id = "Tongyi-MAI/Z-Image-Turbo" if args.model == "turbo" else "Tongyi-MAI/Z-Image"
    steps = args.steps if args.steps is not None else (8 if args.model == "turbo" else 24)
    guidance = args.guidance_scale if args.guidance_scale is not None else (0.0 if args.model == "turbo" else 4.0)
    model_dir = zroot / "ckpts" / model_name

    device = pick_device()
    dtype = pick_dtype(device)

    t0 = time.perf_counter()
    local_path = ensure_model_weights(str(model_dir), repo_id=repo_id, verify=False)
    components = load_from_local_dir(local_path, device=device, dtype=dtype, compile=False)
    set_attention_backend("native")
    t1 = time.perf_counter()

    generator = torch.Generator(device).manual_seed(args.seed)
    image = generate(
        prompt=args.prompt,
        **components,
        height=args.height,
        width=args.width,
        num_inference_steps=steps,
        guidance_scale=guidance,
        generator=generator,
    )[0]
    t2 = time.perf_counter()

    out = Path(args.output).expanduser().resolve()
    out.parent.mkdir(parents=True, exist_ok=True)
    image.save(out)

    print(f"MODEL={model_name}")
    print(f"DEVICE={device}")
    print(f"DTYPE={str(dtype).replace('torch.', '')}")
    print(f"LOAD_SEC={t1 - t0:.2f}")
    print(f"INFER_SEC={t2 - t1:.2f}")
    print(f"TOTAL_SEC={t2 - t0:.2f}")
    print(f"OUTPUT={out}")
    print(f"MEDIA:{out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
