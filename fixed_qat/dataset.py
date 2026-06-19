from __future__ import annotations

from pathlib import Path

import numpy as np
import torch
from torch.utils.data import Dataset

from .artifact import TyAssistArtifact


def strip_single_batch(arr: np.ndarray) -> np.ndarray:
    """DataLoader adds batch dimension, so stored N=1 tensors become CHW."""

    out = np.asarray(arr)
    if out.ndim == 4 and out.shape[0] == 1:
        return out[0]
    return out


class ArtifactFixedPairDataset(Dataset):
    """Single-case dataset used to verify the fixed-QAT training loop.

    It returns the TyAssist LR uint8 input and `tvm_fixed_out_0.npy` target.
    This is not meant to replace your real SR dataset; it is the smallest
    reproducible dataset that proves the PyTorch graph can train while starting
    from an exact fixed-output state.
    """

    def __init__(self, artifact_dir: str | Path) -> None:
        self.artifact = TyAssistArtifact(Path(artifact_dir))
        self.artifact.validate()
        self.x = self.artifact.load_input().astype(np.float32)
        self.y = self.artifact.load_fixed_output().astype(np.float32)

    def __len__(self) -> int:
        return 1

    def __getitem__(self, index: int) -> tuple[torch.Tensor, torch.Tensor]:
        del index
        return torch.from_numpy(strip_single_batch(self.x)), torch.from_numpy(strip_single_batch(self.y))


class NpyPairDataset(Dataset):
    """Numpy pair dataset for quick feature/output distillation experiments.

    `input_dir` and `target_dir` are matched by sorted `.npy` filenames.  Inputs
    are expected to be uint8 NCHW LR tensors; targets can be uint8 or float
    NCHW SR tensors.
    """

    def __init__(self, input_dir: str | Path, target_dir: str | Path) -> None:
        self.inputs = sorted(Path(input_dir).glob("*.npy"))
        self.targets = sorted(Path(target_dir).glob("*.npy"))
        if len(self.inputs) != len(self.targets):
            raise ValueError(f"input/target count mismatch: {len(self.inputs)} vs {len(self.targets)}")
        if not self.inputs:
            raise ValueError(f"no npy pairs found in {input_dir} and {target_dir}")

    def __len__(self) -> int:
        return len(self.inputs)

    def __getitem__(self, index: int) -> tuple[torch.Tensor, torch.Tensor]:
        x = strip_single_batch(np.load(self.inputs[index]).astype(np.float32))
        y = strip_single_batch(np.load(self.targets[index]).astype(np.float32))
        return torch.from_numpy(x), torch.from_numpy(y)
