# Zygon Viewer Wheels

This is the binary-only release repository for
[Zygon Viewer](https://github.com/sealuck/mlirdebugger).

No project source code is stored here. Prebuilt Python wheels are published as
[GitHub Release assets](https://github.com/sealuck/zygon-viewer-wheels/releases).

## Installation

Download both wheel files from the same release into one directory. Stop any
running Model Explorer server, then install them into the same Python
environment:

```bash
python3 -m pip install ./ai_edge_model_explorer-*.whl
python3 -m pip install ./zygon_viewer-*.whl
```

The `zygon-viewer` wheel requires the exact matching
`ai-edge-model-explorer` wheel shipped in that release.

## Examples

Generated ResNet-18 sample artifacts are available under
[`examples/resnet18`](examples/resnet18):

- [`resnet18.fx`](examples/resnet18/resnet18.fx): exported Torch FX graph
- [`resnet18.torch.graph.json`](examples/resnet18/resnet18.torch.graph.json):
  projected Torch graph
- [`resnet18.linalg.graph.json`](examples/resnet18/resnet18.linalg.graph.json):
  projected Linalg graph

These are generated data artifacts, not project source code. The JSON snapshots
use `zygon-viewer/graph/v5` from the current development line; the `v0.4.0`
wheel in Releases uses Graph v4. Local source locations in the samples have
been normalized to paths relative to the source repository.

## Compatibility

- Python 3.9 or newer
- Linux x86-64 for the current native Viewer wheel
- The native wheel uses the `linux_x86_64` platform tag and is not a
  `manylinux` wheel
