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

1. Left action buttons
  - `Node Tools`: opens or focuses the Node Tools workspace.
  - `Inspector`: opens or focuses the Inspector workspace.

2. Menu groups
  - `File`
    - Save, Save Selected, Load
    - Copy JSON
    - Export JPG
    - Show JSON Schema
  - `Arrange`
    - Align (left/center/right/top/middle/bottom)
    - Distribute (horizontal/vertical)
    - Flip (horizontal/vertical)
    - Order (bring forward/backward/front/back)
  - `View`
    - Status and mode filters
    - Hover detail level (`Full`, `Summary`, `Basic`)
    - Clear filters
    - Turn node watching on/off for all nodes
    - Open/Hide Flow panel
    - Open/Hide Layers panel
    - View splash screen
    - Reset overview position
  - `Options`
    - Zoom to New Node toggle

3. Informational and status indicators in top bar
  - `Modes` display (dynamic chips): shows active states such as Connect, Animation, Dynamic Zoom, Boundary Summary, Parallel Links, Watching, and active filters.
  - `Unsaved` chip: appears when edits are pending.
  - `Watch change` alert: appears when watched upstream traffic changes are detected.
  - `Last loaded`: shows the most recently loaded file.

## 4.2 Panels and Floating/Docking

Thunder Star supports both docked sidebars and floating workspaces.

1. Node Tools panel (left)
  - `Float` toggles between docked sidebar and floating draggable panel.
  - Collapse/expand is available in docked mode.

2. Inspector panel (right)
  - `Float` toggles between docked sidebar and floating draggable panel.
  - Collapse/expand is available in docked mode.

3. Node Styles panel
  - Open from Inspector (`Open Styles`).
  - Can be `Dock`ed into Inspector flow or `Float`ed as an independent panel.

4. Flow and Layers panels
  - Open from `View` menu.
  - Independent floating panels that can be moved/resized.

5. Overview (minimap) panel
  - Has its own `Float`/`Dock` toggle.
  - Supports drag navigation and quick viewport repositioning.

## 4.3 Node Tools Workspace

1. Node actions
  - Add node
  - Delete
  - Copy / Paste

2. Links/Connections controls
  - Connect mode
  - Default style for new links (Curved, Ortho, Straight)
  - Allow parallel links

3. Boundary Summary controls
  - Base collapse %
  - Nesting step %

4. Status line and hints
  - Live count (`nodes · links`)
  - Interaction hints (zoom/pan/multi-select shortcuts)

## 4.4 Main Canvas

1. Core editing surface
  - Draw, select, connect, move, resize.

2. Navigation and selection
  - Pan, zoom, lasso select, focus via minimap.

3. Interaction overlays
  - Hover tooltip for traffic/details.
  - Context menu for node/link actions.

## 4.5 Inspector Workspace

The Inspector is context-sensitive and switches between node and link editing.

1. Node inspector
  - Label/type/status/mode
  - Color/shape/size/opacity
  - Text formatting and URL/details
  - Layer membership, lock, watch flag
  - Type-specific config sections (converter, mux/demux, splitter, port node, router)

2. Link inspector
  - Label and endpoint labels
  - Color and thickness
  - Route style and waypoint tools
  - Multiplexing and input filtering
  - Bidirectional/reverse rules
  - Block traffic, endpoint lock/reset, reverse direction

## 4.6 Visual Signals and UI Feedback

1. Top-bar state feedback
  - Mode chips summarize active toggles and filters.
  - Unsaved chip warns when canvas state differs from last save/load baseline.
  - Watch-change indicator surfaces upstream monitoring deltas.

2. On-canvas status feedback
  - Online/offline node outlines.
  - Watch-change visual pulse on affected watched nodes.
  - Semantic/dynamic zoom reduces visual clutter at low zoom levels.

3. Accessibility and workspace recovery
  - `Skip to canvas` link for keyboard-first navigation.
  - Panel collapse expanders restore hidden sidebars.
  - Overview reset and splash access from `View` menu.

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

## 6.1 Complete Node Type Reference (All Types in Type Selector)

This section maps each node type to its primary purpose and whether it has extra type-specific configuration in the Inspector.

1. `analyser`
  - Purpose: analysis/observation node in the diagram.
  - Operation: visual/logical checkpoint only.
  - Extra configuration: none (status/mode are hidden).

2. `arrow`
  - Purpose: directional annotation on the canvas.
  - Operation: visual helper, not a traffic transformer.
  - Extra configuration:
    - Direction angle control.
    - Uses arrow shape by default and border is disabled.

3. `autoConverter`
  - Purpose: rule-driven conversion and forwarding logic.
  - Operation: converts, forwards, or emits multiple products based on input rules.
  - Extra configuration:
    - `Converted to` default product type.
    - `Input rules` (forward, convert, both, multi, both/multi).

4. `boundary`
  - Purpose: visual grouping container for topology domains.
  - Operation: wraps internal nodes and works with boundary summary/dynamic zoom.
  - Extra configuration:
    - Uses border color as primary visual identity.
    - Shape editing is disabled.

5. `converter`
  - Purpose: explicit product-id remapping node.
  - Operation: applies deterministic `from->to` mappings.
  - Extra configuration:
    - `Mappings` list.
    - `Stop upstream` (`converterBlock`) toggle.

6. `customer`
  - Purpose: business/domain endpoint marker.
  - Operation: generic traffic pass-through behavior.
  - Extra configuration: none.

7. `customerSite`
  - Purpose: site/location variant of customer context.
  - Operation: structural modeling node.
  - Extra configuration: none.

8. `demultiplexer`
  - Purpose: channel-based split/routing stage.
  - Operation: traffic exits through mapped channels and link constraints.
  - Extra configuration:
    - Channel Router modal.
    - Channel Manager modal.
    - Channel JSON modal.

9. `generic`
  - Purpose: neutral default node for custom workflows.
  - Operation: standard pass-through processing step.
  - Extra configuration: none.

10. `label`
  - Purpose: text/annotation node.
  - Operation: visual annotation only.
  - Extra configuration:
    - `Border` toggle shown only for label nodes.
    - Status/mode are hidden.

11. `multiplexer`
  - Purpose: channel-based merge stage.
  - Operation: combines selected channels into downstream paths.
  - Extra configuration:
    - `Open Multiplexer Config...` helper (for mux input selection on links).
    - Channel Router modal.
    - Channel Manager modal.
    - Channel JSON modal.

12. `other`
  - Purpose: uncategorized domain object.
  - Operation: standard pass-through processing step.
  - Extra configuration: none.

13. `portNode`
  - Purpose: explicit input/output port mapping node.
  - Operation: traffic only flows through mapped input-port to output-port pairs.
  - Extra configuration:
    - Auto-derived input/output port counts from current links.
    - Mapping editor and mapping visualization.

14. `process`
  - Purpose: generic processing stage.
  - Operation: standard flow step without type-specific transformation.
  - Extra configuration: none.

15. `processSite`
  - Purpose: site/location wrapper for processing domains.
  - Operation: structural modeling node.
  - Extra configuration: none.

16. `product`
  - Purpose: product seed/source identity node.
  - Operation: injects product identity into topology tracing/simulation.
  - Extra configuration:
    - `Pass-through` toggle to allow onward routing through the product node.

17. `productSplitter`
  - Purpose: one-to-many derived product emitter.
  - Operation: outputs all configured derived labels on downstream links.
  - Extra configuration:
    - `Outputs` list (one label per line).
    - `Prefix input` toggle.
    - `Forward node name` toggle.

18. `router` (shown in UI as Network Device)
  - Purpose: rule-based forwarding device.
  - Operation: sends traffic to output links by product-pattern matching; default route when no rules match.
  - Extra configuration:
    - `Open Network Device Config...` modal.

19. `provider`
  - Purpose: upstream/provider domain marker.
  - Operation: structural or generic flow node.
  - Extra configuration: none.

20. `providerSite`
  - Purpose: provider site/location marker.
  - Operation: structural modeling node.
  - Extra configuration: none.

## 6.2 Elements Common Across Nodes

The following node elements are shared across all node types unless noted otherwise:

1. Identity and text
  - Label
  - Details/comment
  - URL (clickable URL icon on canvas)

2. Layout and style
  - Position on canvas
  - Width/height (resizable unless locked)
  - Fill color
  - Shape
  - Opacity
  - Text alignment and vertical label position
  - Font controls (family, style, size, color)

3. Operational controls
  - Locked state (prevents drag/resize/nudge)
  - Monitoring/watch flag
  - Layer membership (primary layer plus additional membership)

4. Status and mode defaults
  - Most functional nodes expose `status` and `mode`.
  - `label`, `analyser`, `arrow`, and `boundary` hide status/mode controls in the Inspector.

## 6.3 Extra Capability Configuration Checklist

Use this quick checklist when configuring advanced node behavior:

1. Conversion logic
  - For `converter`: add one `from->to` mapping per line and decide whether to stop upstream tracing.
  - For `autoConverter`: set a default target and explicit rules before using wildcard rules.

2. Channel logic
  - For `multiplexer`/`demultiplexer`: define channels, then map inputs/outputs in Channel Router.
  - Validate both inbound and outbound channel mappings; unmapped channel paths do not carry traffic.

3. Split logic
  - For `productSplitter`: define output labels first, then decide on prefixing and node-name forwarding.

4. Port logic
  - For `portNode`: confirm input/output links exist so port counts are populated, then map allowed port paths.

5. Rule-based forwarding
  - For `router` (Network Device): add product-pattern rules and set a default output.

## 7. Demo Examples

## 7.1 Converter Demo (Deterministic Mapping)

Goal: strict product transformation through one stage.

Node setup:

1. Add three nodes: `product` -> `converter` -> `process`.
2. Keep all three online/live.
3. In converter mappings, set:

```text
raw_video->video_clean
video_clean->video_for_distribution
```

What to verify:

1. Hover/report at converter output shows mapped product types.
2. Toggling `Stop upstream` changes upstream tracing behavior when conversion occurs.

## 7.2 Auto Converter Demo (Rules + Safe Wildcard)

Goal: forward normal traffic while generating report products.

Node setup:

1. Add: two `product` nodes -> `autoConverter` -> `process`.
2. In autoConverter, set `Converted to` = `fallback_report`.
3. Add rules:

```text
main_feed:both->main_feed_report
backup_feed:both->backup_feed_report
*:forward
```

What to verify:

1. Specific feeds emit both original and report products.
2. Unspecified products continue via wildcard forward rule.

## 7.3 Port Node Demo (Port Mapping Gate)

Goal: prove that only mapped port pairs pass traffic.

Node setup:

1. Add two upstream nodes, one `portNode`, and two downstream nodes.
2. Connect links so the port node has multiple in/out links.
3. Open `Configure Mapping...` and map only one in-port to one out-port.

What to verify:

1. Traffic passes only along the mapped pair.
2. Adding a second mapping enables a second flow path.

## 7.4 Multiplexer/Demultiplexer Demo (Channel Routing)

Goal: bundle and split traffic by channel definition.

Node setup:

1. Add: two product/process sources -> `multiplexer` -> `demultiplexer` -> two outputs.
2. In Channel Manager, define channels (for example `chA`, `chB`).
3. In Channel Router, map source links to channels and demux outputs to channels.

What to verify:

1. Traffic follows only mapped channel routes.
2. Editing channel mapping immediately changes reachable outputs.

## 7.5 Product Splitter Demo (Derived Multi-Output)

Goal: generate multiple derived outputs from one node.

Node setup:

1. Add: `product` -> `productSplitter` -> two downstream nodes.
2. Set splitter outputs:

```text
video_main
video_proxy
audio_main
```

3. Enable `Prefix input` if you want derived labels prefixed with upstream product identity.
4. Enable `Forward node name` to emit splitter label as a product type.

What to verify:

1. Downstream links show all configured derived product labels.
2. Prefix and node-name toggles change emitted product naming as expected.

## 8. Step-by-Step Topology Guides

## 8.1 Build a Small Topology (5-10 Nodes)

Target use case: quick proof-of-concept.

1. Click Add node three times.
2. Set node types to `product`, `process`, `customer`.
3. Enable Connect and link product -> process -> customer.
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

## 9. Connections / Links Guide

This section focuses on connection lifecycle, styling, movement, traffic control, and maintenance workflows.

## 9.1 Add Links

1. Turn on `Connect` from Node Tools.
2. Click source node, then click target node to create a directed link.
3. Use default connection style buttons to choose how new links are drawn:
  - `Curved`
  - `Ortho`
  - `Straight`
4. If you need more than one link between the same pair of nodes, enable `Allow parallel links`.

Notes:

1. Link count updates in the status line (`X nodes · Y links`).
2. If parallel links are disabled, duplicate source-target connections are prevented.

## 9.2 Link Styling and Labels

Select a link to open the Link Inspector.

1. Labeling
  - Set main `Label`.
  - Set `Source label` and `Target label` independently.
  - Toggle H/V orientation for each label.
  - Drag any link label on canvas to reposition.

2. Visual styling
  - Set `Color`.
  - Use `Last` to reapply your previously used link color.
  - Set `Thickness` (slider or numeric input).

3. Route shape
  - Use `Route Style` to switch between Curved, Orthogonal, and Straight.
  - Use context action `Straighten link` / `Use routed path` for quick toggling.

## 9.3 Link Traffic Behavior and Filtering

1. `Multiplexed`
  - Marks a link as carrying multiplexed traffic bundles.
  - Usually paired with `muxInputs` metadata.

2. `Mux inputs`
  - Defines which upstream inputs are bundled on this link.
  - Enter manually or use `Pick mux inputs...`.
  - Supports direct refs and wildcard/exclusion rules.

3. `Allowed inputs`
  - Whitelist/filter for what bundled inputs may traverse the link.
  - Enter manually or use `Pick allowed inputs...`.
  - Supports `*` wildcard and `!` exclusions.

4. `Bidirectional`
  - Allows traffic in both source->target and target->source directions.
  - Exposes reverse-direction rule fields:
    - `Mux inputs (reverse)`
    - `Allowed inputs (reverse)`

5. `Block traffic`
  - Hard stop for all traffic on the selected link.
  - Also available from right-click context menu (`Block all traffic` / `Unblock traffic`).

## 9.4 Moving Links and Endpoints

1. Endpoint handles
  - Drag source handle (orange) or target handle (green) to reattach endpoint to any point on a node border.

2. Endpoint lock
  - Enable `Lock endpoints` to keep endpoint anchors fixed when node sizes change.

3. Reset endpoint anchors
  - Use `Reset Endpoints` when anchors have drifted and you want default attachment positions.

4. Orthogonal shaping with waypoints
  - Set route style to `Orthogonal`.
  - Click `Add Waypoint`, then click link to place waypoint.
  - Drag waypoint dots to reshape path.
  - Use `Clear Waypoints` to restore simple orthogonal routing.

5. Direction maintenance
  - Use `Reverse Direction` to swap source/target direction while preserving link data.

## 9.5 Other Useful Link Functions

1. Connection health
  - `Connections` row shows whether both endpoints are connected.

2. Selection and editing
  - Links can be selected directly and edited with inspector fields.
  - Multi-select supports applying shared link properties in batches.

3. Channel-based link routing context
  - For multiplexer/demultiplexer workflows, link behavior is additionally controlled by channel mappings in:
    - Channel Router
    - Channel Manager
    - Channel JSON

## 9.5.1 Quick Link Field Troubleshooting Table

| Link field | When to use | Common failure symptom |
|---|---|---|
| `Label` / endpoint labels | Clarify path purpose and endpoint role in dense diagrams | Wrong link edited because visually similar links are hard to distinguish |
| `Color` | Group paths by service/domain/fault-state | Team reads wrong route as primary/backup due to uniform colors |
| `Thickness` | Emphasize critical links or capacity tiers | Important path is overlooked during incident review |
| `Route Style` | Improve readability around crowded nodes (`Orthogonal` is best for lane-like layouts) | Link crossings make topology ambiguous |
| `Multiplexed` | Mark links that carry bundled mux traffic | Demux behavior looks incorrect because upstream link was never marked multiplexed |
| `Mux inputs` | Declare which source products are bundled on a mux path | Expected source product never appears downstream |
| `Allowed inputs` | Restrict/whitelist which mux inputs may pass a branch | Wrong branch receives traffic, or intended branch remains empty |
| `Bidirectional` | Support normal and reverse/fallback traffic on the same link | Reverse path never activates even though topology appears connected |
| `Mux inputs (reverse)` | Define bundled inputs specifically for reverse direction | Bidirectional link enabled, but reverse flow still missing product types |
| `Allowed inputs (reverse)` | Apply reverse-direction whitelist constraints | Reverse traffic leaks to wrong branch or is fully blocked |
| `Block traffic` | Force temporary outage/maintenance simulation on a path | Flow appears "broken" because link was left blocked after testing |
| `Lock endpoints` | Preserve manual anchor placement while resizing/moving nearby nodes | Endpoints jump after node resize and path alignment is lost |
| `Add/Clear Waypoint` | Shape orthogonal routes around obstacles | Link overlaps labels/nodes after layout changes |
| `Reset Endpoints` | Recover from overly tweaked endpoint anchors | Link appears attached to awkward border points after edits |
| `Reverse Direction` | Correct source-target orientation without recreating link | Filters/rules behave opposite to expectation due to wrong direction |

## 9.6 Link Demo Examples

## 9.6.1 Demo: Build and Style Parallel Links

Goal: create two visual routes between same nodes with distinct styles.

1. Add two nodes (`product` and `process`).
2. Enable `Allow parallel links`.
3. Create first link and keep it Curved.
4. Create second link and set it Orthogonal.
5. Give each link a unique color, label, and thickness.

What to verify:

1. Both links coexist between the same endpoints.
2. Style differences remain clear in canvas and inspector.

## 9.6.2 Demo: Multiplex + Allowed Input Filtering

Goal: permit only selected mux traffic on a downstream branch.

1. Build `product A` + `product B` -> `multiplexer` -> `demultiplexer` -> two outputs.
2. On mux output link:
  - Enable `Multiplexed`.
  - Set `Mux inputs` to include both products.
3. On one demux output link:
  - Set `Allowed inputs` to only product A pattern.
4. On second demux output link:
  - Set `Allowed inputs` to only product B pattern.

What to verify:

1. Each branch carries only its permitted input set.
2. Editing allowed rules immediately changes visible flow paths.

## 9.6.3 Demo: Bidirectional Rules + Block Control

Goal: model maintenance by allowing reverse traffic and temporarily blocking path.

1. Select a link in an active flow path.
2. Enable `Bidirectional`.
3. Add reverse rules in `Mux inputs (reverse)` and `Allowed inputs (reverse)`.
4. Turn on `Block traffic` and observe flow stop.
5. Turn block off and observe flow recovery.

What to verify:

1. Reverse rule fields appear only when bidirectional is enabled.
2. Block toggle immediately suppresses and restores link traffic.

## 9.6.4 Demo: Endpoint Reposition + Orthogonal Waypoints

Goal: reshape a busy link path for readability.

1. Set selected link `Route Style` to `Orthogonal`.
2. Drag source and target endpoint handles to cleaner attachment points.
3. Click `Add Waypoint` and place 2-3 waypoints around congested areas.
4. Drag waypoints to align with diagram lanes.
5. Enable `Lock endpoints`.

What to verify:

1. Path avoids overlapping nodes/labels.
2. Endpoint anchors remain stable when nearby nodes are resized.

## 10. Suggested Build Workflow

1. Sketch structure first (domains and boundaries).
2. Add flow logic (mux/demux/converter) second.
3. Add rules and constraints third.
4. Validate with:
  - Flow animation
  - Hover traffic
  - Show traffic at this point (Summary then Details)
5. Save milestone JSON files frequently.

## 11. Keyboard and Interaction Shortcuts

1. `Ctrl/Cmd + C`: Copy selection
2. `Ctrl/Cmd + V`: Paste
3. `Ctrl/Cmd + Z`: Undo
4. `Ctrl/Cmd + Y`: Redo
5. `Delete` or `Backspace`: Delete selection
6. `Enter`: Select focused node/link
7. Arrow keys: Nudge focused node
8. `Shift + F10` or Context Menu key: open context menu
9. Hold `Space` + drag: Pan

## 12. Troubleshooting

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

## 13. Final Notes

Thunder Star scales from simple 3-node demos to large, layered network topologies. The best results come from consistent product naming, strict input constraints, and frequent use of Summary reports while iterating.