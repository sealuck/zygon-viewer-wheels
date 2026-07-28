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

These are generated data artifacts, not project source code. Both JSON
snapshots use `zygon-viewer/graph/v4` and were generated with the released
`v0.4.0` Viewer wheel.

### Open the samples

After installing the matching wheels, run Model Explorer from the repository
root. The FX sample is projected to Graph v4 at load time:

```bash
model-explorer examples/resnet18/resnet18.fx
```

The pre-projected Graph v4 JSON samples can be opened directly:

```bash
model-explorer examples/resnet18/resnet18.torch.graph.json
model-explorer examples/resnet18/resnet18.linalg.graph.json
```

Multiple samples can also be loaded into one Model Explorer session:

```bash
model-explorer \
  examples/resnet18/resnet18.torch.graph.json \
  examples/resnet18/resnet18.linalg.graph.json
```

Model Explorer opens the web UI in a browser and keeps the server running in
the terminal. Press `Ctrl+C` to stop it before changing wheel versions.

## Compatibility

- Python 3.9 or newer
- Linux x86-64 for the current native Viewer wheel
- The native wheel uses the `linux_x86_64` platform tag and is not a
  `manylinux` wheel
