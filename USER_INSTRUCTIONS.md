# User Instructions: Thunder Star Network Builder

## Introduction
`thunder-star-grouping.html` is an interactive topology/flow-diagram editor for building and simulating network-style diagrams.

It is designed for:
1. Creating node/link diagrams quickly.
2. Modeling product flow through links, multiplexers, demultiplexers, and converters.
3. Exploring large diagrams with zoom, fit, filtering, and boundary summarization.
4. Saving/loading JSON diagrams for repeatable workflows.

## Objectives of the File
This file supports four main objectives:
1. Visual modeling: build diagrams with node types, custom shapes, labels, and styles.
2. Behavioral modeling: simulate flow animation and conversion/multiplex behavior.
3. Analysis and navigation: inspect links, use filters, boundary summary, and URL actions.
4. Portability: save diagrams to JSON, load/merge existing files, and export images.

## Main Functions and Features
## Top Bar
1. `File` menu:
- `Save`: Download current topology as JSON.
- `Load`: Load a JSON topology file.
- `Copy JSON`: Copy full diagram JSON to clipboard.
- `Export JPG`: Export canvas content as JPG.
- `Show JSON Schema`: Show a schema summary modal.
2. `Modes` indicator:
- Shows active toggled states such as `Animation`, `Boundary Summary`, `Connect`, and `Parallel Links`.
3. `Last loaded` indicator:
- Displays the last loaded filename and persists between sessions using local storage.
4. `Inspector` button:
- Toggles the right inspector panel.

## Node Tools Panel
1. `Add node`: creates a node at the current pointer location.
2. `Connect`: enter connect mode to create links.
3. `Delete`: delete selected node(s) or link.
4. `Copy` / `Paste`: duplicate selected nodes and internal links.
5. Layer tools:
- `Bring forward`
- `Send backward`
- `Bring to front`
- `Send to back`
6. `Allow parallel links`: permits multiple links with same source/target.
7. `Flow Animation` controls:
- Toggle animation on/off.
- Set particle limit.
8. `Boundary Summary` controls:
- `Base collapse %`
- `Nesting step %`
- These are active when Dynamic Zoom is enabled.

## Canvas and Navigation
1. Mouse wheel: zoom centered on pointer.
2. `Fit`: auto-fit content to visible canvas.
3. `Reset`: reset view transform.
4. Pan:
- Hold `Space` and drag.
- Or middle mouse drag.
5. Multi-select:
- `Shift` or `Ctrl/Cmd` click to add/remove selection.
6. Lasso selection:
- Click-drag on empty canvas.

## Inspector Functions
## Node Inspector
1. Type: `generic`, `product`, `source`, `sink`, `process`, `analyser`, `label`, `multiplexer`, `demultiplexer`, `converter`, `arrow`, `boundary`.
2. Geometry/style:
- Width, height, shape, fill color, opacity.
3. Text:
- Alignment, vertical position, font family, style, size (up to `128px`), font color.
4. Status/mode:
- `online/offline`, `live/standby/both`.
5. Metadata:
- URL and comment/details.

## Link Inspector
1. Label and color.
2. Stroke width.
3. Routing style: `Curved` or `Orthogonal`.
4. Waypoint editing for orthogonal links.
5. Multiplexing fields:
- `Multiplexed`
- `muxInputs`
- `allowed inputs`

## Specialized Behaviors
1. Converter nodes:
- Mapping format: `fromId->toId` (one mapping per line).
- Optional `Stop upstream` behavior.
2. Boundary nodes:
- Can summarize/hide internals when zoomed out (with Dynamic Zoom + Boundary Summary).
3. URL actions:
- Nodes and links with valid URLs support right-click `Go to URL...`.

## Keyboard and Interaction Shortcuts
1. `Ctrl/Cmd+C`: copy selected nodes.
2. `Ctrl/Cmd+V`: paste.
3. `Ctrl/Cmd+Z`: undo.
4. `Ctrl/Cmd+Y`: redo.
5. `Delete` or `Backspace`: delete selection.
6. On focused node:
- `Enter`: select.
- Arrow keys: nudge.
7. Context menu key support:
- `ContextMenu` key or `Shift+F10` on focused node/link.

## Load, Merge, and Visibility Behavior
1. Load a JSON file from `File -> Load`.
2. If the current canvas is non-empty, choose:
- `OK`: replace current diagram.
- `Cancel`: merge loaded diagram into existing one.
3. After load/merge, the view auto-fits (same effect as pressing `Fit`).
4. The top bar updates `Last loaded` with the file name.

## How to Build Diagrams
## Example 1: Basic Source-to-Sink Flow
Goal: demonstrate basic nodes, links, and animation.

1. Add three nodes.
2. In inspector, set types to:
- Node A: `source`
- Node B: `process`
- Node C: `sink`
3. Enable `Connect`, then link `source -> process -> sink`.
4. Set all three nodes to `online` and `live`.
5. Turn on `Flow Animation`.
6. Increase `Particle limit` to see stronger flow.

Expected result:
- Animated particles move along active links.
- Top bar mode indicator shows `Animation`.

## Example 2: Multiplexer and Demultiplexer
Goal: demonstrate mux metadata and allowed downstream inputs.

1. Create product nodes `p1`, `p2`, and one `multiplexer` node.
2. Connect `p1 -> mux` and `p2 -> mux`.
3. Create one output link from mux to a process node.
4. Select output link and enable `Multiplexed`.
5. Set `muxInputs` to `p1,p2` (or use picker).
6. Add `demultiplexer` path and set `allowed inputs` on its output links.

Expected result:
- Links model bundled inputs.
- Allowed lists constrain downstream traversal behavior.

## Example 3: Converter Mapping
Goal: demonstrate product conversion.

1. Create `product` node `rawA`, `converter`, and downstream `process`.
2. Connect `rawA -> converter -> process`.
3. Select converter and add mapping:

```text
rawA->cleanA
```

4. Optionally enable `Stop upstream`.
5. Run animation with active node states.

Expected result:
- Flow product identity changes at converter according to mapping.

## Example 4: Boundary Summary and Dynamic Zoom
Goal: demonstrate abstraction of large diagrams.

1. Create a `boundary` node large enough to contain several nodes.
2. Place child nodes inside the boundary and connect them.
3. Enable `Dynamic Zoom` from zoom toolbar.
4. Use `Base collapse %` and `Nesting step %` to tune behavior.
5. Zoom out until summary behavior appears.

Expected result:
- Internal details collapse progressively.
- Top bar mode indicator shows `Boundary Summary` when active.

## Example 5: URL-Driven Navigation
Goal: demonstrate node/link URL actions.

1. Select a node and set URL in inspector, for example `https://example.com`.
2. Right-click node and choose `Go to URL...`.
3. Repeat with a link that has a URL in JSON data.

Expected result:
- Browser opens URL in a new tab.

## Optional JSON Starter Example
Use this starter file with `Load`:

```json
{
  "nodes": [
    {"id":"n1","x":220,"y":180,"w":140,"h":48,"type":"source","label":"Source A","status":"online","mode":"live"},
    {"id":"n2","x":460,"y":180,"w":160,"h":48,"type":"converter","label":"Converter","status":"online","mode":"live","converterMappings":[{"from":"n1","to":"n3"}],"converterBlock":true},
    {"id":"n3","x":740,"y":180,"w":140,"h":48,"type":"sink","label":"Sink","status":"online","mode":"live"}
  ],
  "links": [
    {"source":"n1","target":"n2","label":"raw","color":"#475569","strokeWidth":2,"routing":"orthogonal"},
    {"source":"n2","target":"n3","label":"clean","color":"#0ea5e9","strokeWidth":3,"routing":"orthogonal"}
  ]
}
```

## Practical Tips
1. Use `Fit` often after major edits.
2. For large graphs, enable Dynamic Zoom and tune Boundary Summary.
3. Keep product IDs consistent when using mux and converter mappings.
4. Save versions frequently as JSON snapshots (`Save`).
5. Use `Copy JSON` before risky edits for quick rollback.

## Troubleshooting
1. No visible flow:
- Check node `status` and `mode`.
- Ensure animation is enabled.
- Ensure particle limit is above `0`.
2. Load looks empty:
- Use `Fit` (auto-fit already runs after load).
- Confirm node coordinates and dimensions in JSON.
3. URL menu not shown:
- Ensure URL is valid `http://` or `https://`.

## End State
With these workflows, you can create simple process diagrams, advanced mux/demux topologies, conversion chains, and large boundary-based hierarchical maps while preserving data in JSON for reuse.