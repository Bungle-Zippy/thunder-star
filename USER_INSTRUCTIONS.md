# Thunder Star User Manual

## 1. Introduction

Thunder Star is a browser-based topology editor and traffic simulation tool. It is designed to model network-like flows using nodes, links, product labels, and transformation logic.

The main goals are:

1. Build visual topologies quickly.
2. Simulate and inspect traffic behavior.
3. Configure advanced routing logic (mux, demux, converter, auto-converter, splitter).
4. Save and reuse topologies as JSON.

## 2. What Each File Does

This workspace includes one main application file plus example and guide files:

1. `thunder-star-grouping.html`
  - The complete application (UI, rendering, simulation logic, and data model).
  - Open this file in a browser to use the tool.

2. `README.md`
  - Short entry point with quick-start basics.

3. `USER_INSTRUCTIONS.md`
  - This full user manual.

4. `QUICK-START.md`, `QUICK-TEST.md`
  - Fast walkthroughs for loading and testing example scenarios.

5. `BIDIRECTIONAL-STACK-GUIDE.md`
  - Design pattern documentation for resilient bidirectional converter stacks.

6. `park-pk7-bidirectional-optimized.json`
  - Ready-to-load example topology.

7. `MAINTENANCE-SCENARIOS.md`
  - Scenario-focused operational examples.

## 3. How the Application Works

Thunder Star models traffic as product identities that move along links through active nodes.

Core logic concepts:

1. Node state gates traffic:
  - `status`: online/offline
  - `mode`: live/standby/both

2. Link metadata controls what can pass:
  - `multiplexed`
  - `muxInputs`
  - `allowedInputs`

3. Specialized nodes transform behavior:
  - `converter`: explicit `from->to` mappings
  - `autoConverter`: rule-based conversion, forwarding, or both
  - `productSplitter`: emits multiple product outputs

4. Visualization layers:
  - Main canvas for editing
  - Minimap overview for navigation
  - Dynamic zoom and boundary summary for large topologies

5. Analysis tools:
  - Right-click node traffic report (Summary and Details)
  - Watch upstream traffic and change tracking

## 4. Interface Tour

## 4.1 Top Menu Bar

1. `File`
  - `Save`: download current topology JSON
  - `Load`: load JSON and auto-fit
  - `Copy JSON`: copy topology data
  - `Export JPG`: export canvas image
  - `Show JSON Schema`: view schema summary

2. `View`
  - Filter by status (`Any`, `Online`, `Offline`)
  - Filter by mode (`Any`, `Live`, `Standby`)
  - Hover behavior:
    - `Show Full Traffic`
    - `Show Summary of Traffic`
  - Bulk watching controls:
    - Turn on watching for all nodes
    - Turn off watching for all nodes

3. `Modes` indicator
  - Shows active modes such as Animation, Connect, Dynamic Zoom, Boundary Summary, Watching.

4. `Last loaded`
  - Shows most recently loaded file name.

5. `Inspector` button
  - Toggles right-side inspector panel.

## 4.2 Left Panel (Node Tools)

1. Editing tools:
  - Add node
  - Connect
  - Delete
  - Copy/Paste

2. Layer ordering:
  - Bring forward/backward
  - Bring to front/back

3. Link behavior:
  - Allow parallel links
  - Default route style for new links (Curved or Orthogonal)

4. Flow Animation:
  - Enable/disable animation
  - Particle limit slider

5. Boundary Summary controls:
  - Base collapse %
  - Nesting step %

## 4.3 Main Canvas

1. Draw and connect nodes.
2. Select single or multiple elements.
3. Pan, zoom, lasso-select.
4. Use context menu for traffic inspection and URL actions.

## 4.4 Right Panel (Inspector)

The inspector is context-sensitive.

1. Node inspector fields:
  - Label, type, width, height, shape
  - Color, opacity
  - Status and mode
  - Text alignment, vertical position, font family/style/size/color
  - URL and Details text

2. Node-specific sections:
  - Multiplexer configuration
  - Converter and auto-converter configuration
  - Product splitter output configuration

3. Link inspector fields:
  - Label, color, thickness
  - Multiplexed toggle
  - Mux inputs
  - Allowed inputs
  - Route style and waypoint controls

## 4.5 Bottom-Right Navigation Tools

1. Zoom controls: plus/minus, Reset, Fit.
2. Dynamic Zoom toggle.
3. Overview panel toggle.
4. Minimap:
  - Click or drag to refocus viewport.

## 4.6 Page Function and Highlighted Areas (At a Glance)

This page is an interactive topology workbench. You use it to design node/link diagrams, simulate product flow, and inspect network behavior while editing.

Key highlighted areas:

1. Top Menu Bar
  - Purpose: global actions and filtering.
  - Areas to notice:
    - `File` menu for Save/Load/Export/Schema.
    - `View` menu for status/mode filters and hover traffic detail level.
    - `Modes` and `Last loaded` indicators for live state awareness.
    - `Inspector` toggle for opening/closing the right panel quickly.

2. Left Panel: Node Tools
  - Purpose: diagram construction and operational toggles.
  - Areas to notice:
    - Creation/edit controls: Add, Connect, Delete, Copy/Paste.
    - Stacking order tools for visual layering.
    - Parallel-links toggle and default route style (Curved/Ortho).
    - Flow animation controls (enable + particle limit).
    - Boundary Summary controls for nested-boundary collapse thresholds.
    - Layers manager for active layer selection and organization.

3. Main Canvas
  - Purpose: the primary editing surface where topology is rendered.
  - Areas to notice:
    - Node and link drawing space (SVG viewport).
    - Hover tooltip area for node details and traffic summaries.
    - Lasso-selection box for multi-select workflows.
    - Right-click context menu for traffic reports, watch actions, URL opening, and layer actions.

4. Right Panel: Inspector
  - Purpose: context-sensitive property editor for selected node/link.
  - Areas to notice:
    - Node basics: label, type, size, shape, color, opacity.
    - Behavior controls: status, mode, lock, layer membership.
    - Link tuning: thickness, route style, multiplexing, input constraints.
    - Advanced sections for converters, auto-converters, and splitter behavior.

5. Zoom and Navigation Cluster (Bottom-Right)
  - Purpose: camera/viewport control for large diagrams.
  - Areas to notice:
    - Zoom out/in buttons and current zoom percentage.
    - `Reset` and `Fit` for camera recovery and framing all content.
    - Dynamic Zoom toggle (`◆`) to reduce visual detail at low zoom.
    - Overview toggle plus minimap panel for fast navigation.

6. Status Bullets and Visual State Signals
  - Purpose: quickly communicate health and flow state without opening dialogs.
  - Areas to notice:
    - Node border color state:
      - Online nodes use a green status outline.
      - Offline nodes use a red status outline.
    - Tooltip traffic bullets:
      - Hover details can list traffic items as bullet lines (`• product-name`).
      - Detail level depends on `View` menu hover mode.
    - Watch-change pulse:
      - Watched nodes with detected traffic changes pulse with a highlighted animated border.
    - Top mode chips:
      - Active modes (Animation, Connect, Dynamic Zoom, Boundary Summary, Watching) appear in the mode display.

7. Other Interesting Parts
  - `Skip to canvas` accessibility link for keyboard users.
  - Collapsible left/right panels with expanders for maximum canvas space.
  - Traffic-at-point modal with `Summary`, `Simple`, and `Details` tabs plus row filtering.
  - Semantic zoom behavior that automatically hides low-priority labels/icons when zoomed out.

## 5. Panels, Views, and Reports

## 5.1 Show Traffic at This Point

Right-click a node and choose `Show traffic at this point.`

The modal has two tabs:

1. `Summary`
  - Input and Output summaries.
  - Includes product, source, target, and final destination context.
  - Built-in search box for filtering summary rows.

2. `Details`
  - Full row-by-row traffic table with:
    - Product
    - Source
    - Originating Source
    - Incoming Link
    - Target
    - Outgoing Link
    - Product Type
    - Multiplexed flag
    - Mux Inputs
    - Allowed Inputs
  - Built-in search for detailed rows.

## 5.2 Hover Over Traffic View

From View menu:

1. `Show Full Traffic`
  - Hover tooltips show complete traffic detail.

2. `Show Summary of Traffic`
  - Hover tooltips show deduplicated originating sources only.

## 5.3 Watch Upstream Traffic

Right-click a node:

1. `Watch upstream traffic`
2. `View watched traffic changes`

Use this for quick operational checks when changing node status/mode.

## 6. Component Catalog

## 6.1 Common Node Types

1. `source`: traffic origin.
2. `sink`: terminal destination.
3. `process`: generic processing step.
4. `product`: named product seed.
5. `provider`, `providerSite`, `customer`, `customerSite`, `processSite`: domain-specific structure.
6. `label`, `arrow`, `other`: visual/annotation helpers.
7. `boundary`: grouping and zoom-summary wrapper.

## 6.2 Flow Logic Node Types

1. `multiplexer`
  - Bundles multiple upstream products.

2. `demultiplexer`
  - Splits traffic using allowed-input constraints.

3. `converter`
  - Explicit mappings, one per line:

  ```text
  in_product->out_product
  ```

4. `autoConverter`
  - Rule-driven behavior:

  ```text
  *:forward
  camA:convert->camA_report
  camB:both->camB_report
  C:multi->C1,C2
  D:both/multi->D_raw,D_report
  ```

5. `productSplitter`
  - Emits multiple configured output labels.
  - Optional prefixing by input and node-name forwarding.

## 7. Configuration Examples

## 7.1 Converter Example

Use when you need deterministic mappings.

```text
raw_video->video_clean
video_clean->video_for_distribution
```

## 7.2 Auto Converter Example (Safe Pattern)

Use explicit source products to avoid accidental growth loops.

```text
main_feed:both->main_feed_report
backup_feed:both->backup_feed_report
*:forward
```

## 7.3 Link Filtering Example

Use link-level allowed inputs to constrain resilience paths.

```text
allowedInputs: outbound_sw, outbound_fw
```

or with exclusion style rules:

```text
* , !* report*
```

## 8. Step-by-Step Topology Guides

## 8.1 Build a Small Topology (5-10 Nodes)

Target use case: quick proof-of-concept.

1. Click Add node three times.
2. Set node types to `source`, `process`, `sink`.
3. Enable Connect and link source -> process -> sink.
4. Select each node and set status `online`, mode `live`.
5. In left panel, enable Flow Animation.
6. Set particle limit to 20-40.
7. Right-click process node and open traffic report.
8. Check Summary tab for inputs/outputs.
9. Save as JSON (File -> Save).

Expected result:
Flow appears immediately and traffic report shows one clear chain.

## 8.2 Build a Medium Topology (15-40 Nodes)

Target use case: service chain with branch/merge behavior.

1. Create two product/source nodes and one multiplexer.
2. Create one converter, one demultiplexer, and two sink/process endpoints.
3. Connect sources to multiplexer, then to converter, then to demultiplexer, then to outputs.
4. For mux outgoing link:
  - Set `Multiplexed` on.
  - Set `muxInputs` via picker.
5. For each demux output link:
  - Configure `Allowed inputs` to control branch eligibility.
6. Configure converter mappings, for example:

  ```text
  source_A->A_processed
  source_B->B_processed
  ```

7. Add labels and colors to identify branches.
8. Use View filters to verify status/mode combinations.
9. Toggle Hover view between Full and Summary to compare detail level.
10. Save a baseline JSON and export JPG for documentation.

Expected result:
You can validate branch rules and transformed product identities in both hover and report views.

## 8.3 Build a Large Topology (50+ Nodes)

Target use case: production-scale or multi-domain architecture.

1. Start with major domains:
  - Ingest
  - Core processing
  - Resilience bypass
  - Egress
2. Add boundary nodes around each domain.
3. Build each domain internally with converter/mux/demux patterns.
4. Keep naming consistent for product IDs (prefix by domain).
5. Add resilience links and constrain with `Allowed inputs`.
6. Enable Dynamic Zoom and set Boundary Summary thresholds:
  - Base collapse: 40-50%
  - Nesting step: 8-12%
7. Turn Overview panel on for fast navigation.
8. Use watch mode on critical nodes (handoff points and egress points).
9. Run traffic report on critical nodes and verify Summary results.
10. Test maintenance scenarios:
  - Set one node offline per layer and observe reroute behavior.
11. Create versioned snapshots:
  - baseline
  - maintenance
  - degraded-path
12. Export final JPG and save final JSON.

Expected result:
Large topologies remain understandable through boundaries, minimap navigation, watch mode, and summary reporting.

## 9. Suggested Build Workflow

1. Sketch structure first (domains and boundaries).
2. Add flow logic (mux/demux/converter) second.
3. Add rules and constraints third.
4. Validate with:
  - Flow animation
  - Hover traffic
  - Show traffic at this point (Summary then Details)
5. Save milestone JSON files frequently.

## 10. Keyboard and Interaction Shortcuts

1. `Ctrl/Cmd + C`: Copy selection
2. `Ctrl/Cmd + V`: Paste
3. `Ctrl/Cmd + Z`: Undo
4. `Ctrl/Cmd + Y`: Redo
5. `Delete` or `Backspace`: Delete selection
6. `Enter`: Select focused node/link
7. Arrow keys: Nudge focused node
8. `Shift + F10` or Context Menu key: open context menu
9. Hold `Space` + drag: Pan

## 11. Troubleshooting

1. No flow visible:
  - Ensure node status is online and mode is live/both.
  - Verify particle limit is above zero.

2. Wrong branch used:
  - Re-check link `Allowed inputs` and mux input selection.

3. Report looks empty:
  - Confirm selected node has reachable inbound/outbound traffic.
  - Remove View filters temporarily.

4. Performance feels slow on large graph:
  - Reduce particle limit.
  - Enable Dynamic Zoom.
  - Use boundary summary settings.

## 12. Final Notes

Thunder Star scales from simple 3-node demos to large, layered network topologies. The best results come from consistent product naming, strict input constraints, and frequent use of Summary reports while iterating.