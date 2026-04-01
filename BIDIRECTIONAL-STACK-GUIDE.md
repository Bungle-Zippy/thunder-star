# Thunder Star Bi-directional Stack Implementation Guide

## Overview
This guide explains how to implement a resilient, bi-directional network stack using **converters**, **multiplexers**, **demultiplexers**, and link metadata—avoiding the need to duplicate stack components.

## Key Design Pattern: Single Stack, Multiple Traffic Paths

### Problem (Original Design)
- **Duplicated stack**: Left side for inbound (PK7-EOO → INPUT), right side for outbound (PK7-NOO → OUTPUT)
- **Complexity**: ~12 nodes duplicated = 24+ nodes total
- **Resilience loops**: Cross-linking creates risk of traffic routing incorrectly
- **Maintenance burden**: Modify logic in 2 places

### Solution (Optimized Design)  
- **Single stack instance**: 3 converter layers (Switch, Firewall, Routing)
- **Complexity**: 3 core nodes + MUX/DMUX entry/exit = 5 active nodes
- **Resilience control**: Link metadata (`allowedInputs`) prevents wrong loops
- **Maintenance**: Modify logic in 1 place
- **Boundary encapsulation**: Optional boundary node summarizes when zoomed out

---

## Implementation Details

### 1. Node Level: Converters for Bi-directionality

**What is a Converter?**
- A converter node maps incoming product IDs to outgoing product IDs
- Example: "inbound_traffic → sw_processed" means: "when inbound_traffic arrives, output sw_processed"
- Can output multiple product types simultaneously

**Why Converters Instead of Duplicates?**
Each layer acts as a **service processor** that:
1. Accepts inbound traffic (primary path)
2. Outputs processed traffic (downstream)
3. Also receives resilience/fallback traffic from downstream layers
4. Can route traffic back upstream during faults (without creating loops, thanks to metadata)

**Example: Switch Layer Converter**
```
Mappings (in Thunder Star inspector):
  inbound_traffic→sw_processed       # Primary: incoming traffic processed
  fw_processed→outbound_sw           # Receives processed flow from firewall
  rt_processed→sw_resilience         # Receives resilience traffic from routing
```

This single node handles:
- **Inbound**: Processes raw traffic entering the stack
- **Normal outbound**: Relays firewall's output downstream
- **Resilience inbound**: Receives fallback traffic from routing layer during faults

---

### 2. Entry/Exit Level: Multiplexer & Demultiplexer

**Entry Point: Multiplexer ("Entry MUX")**
- Bundles incoming raw traffic with a product type tag: `inbound_traffic`
- All products passing through are tagged with this ID
- Thunder Star's mux metadata can specify which inputs are included
- **Purpose**: Creates a single entry point; prevents multiple raw sources from conflicting

**Exit Point: Demultiplexer ("Exit DMUX")**
- Receives processed traffic: `rt_processed` from routing layer
- Can split back to multiple output links if needed (rare in this case)
- **Purpose**: Single exit point for controlled egress

**Why This Pattern?**
- Eliminates duplicate entry/exit logic
- Each product type flows through once with metadata tracking
- Animation/inspection shows the complete path in a single traversal

---

### 3. Link Level: Metadata to Prevent Resilience Loops

**The Challenge:**
With resilience cross-links, traffic can loop incorrectly:
```
Switch → Routing → Back to Switch → Routing (loop!)
```

**The Solution: `allowedInputs` Metadata**
Each resilience/fallback link specifies which product types can use it:

**Resilience Bypass (Switch → Routing):**
```json
{
  "source": "n_sw_layer",
  "target": "n_rt_layer",
  "label": "sw→rt bypass (resilience)",
  "allowedInputs": ["outbound_sw"]
}
```
- Only `outbound_sw` products can flow on this link
- `inbound_traffic` cannot use this link (prevented by metadata)
- Traffic from firewall cannot reroute here

**Fallback (Routing → Switch):**
```json
{
  "source": "n_rt_layer",
  "target": "n_sw_layer",
  "label": "rt→sw fallback",
  "allowedInputs": ["rt_resilience"]
}
```
- Only `rt_resilience` products (output from routing's converter mappings) can use this
- Creates a controlled feedback loop for fault scenarios
- Traffic cannot loop indefinitely because product types change at each hop

---

## How to Load and Use

### Load into Thunder Star

1. **Open Thunder Star**: Open `thunder-star-grouping.html` in your browser
2. **Load the example**: 
   - Click top `File` → `Load`
   - Select `park-pk7-bidirectional-optimized.json`
3. **View as auto-fitted**: The canvas will auto-fit to show all nodes

### Enable Animation to See Flow

1. Click `Node Tools` → `Flow Animation` (left panel)
2. Increase `Particle limit` to 30-50 for visibility  
3. Watch particles flow: Data In → MUX → Switch → Firewall → Routing → DMUX → Destination
4. During resilience scenarios, particles take fallback paths (shown in amber/gold)

### Inspect and Modify

**To view converter mappings:**
1. Click on any layer (Switch/Firewall/Routing)
2. Right panel (Inspector) shows `Node Type: converter`
3. Scroll down to see `Converter Mappings` field
4. Edit to add/remove product types

**To view link metadata:**
1. Click on a resilience link (amber colored)
2. Inspector shows `Allowed inputs` field
3. This prevents unintended routing

**To test resilience:**
1. In a real scenario, you'd use "Watch upstream traffic" (right-click node)
2. Change product types to simulate switching to fallback paths
3. Observe how `allowedInputs` metadata constrains the flow

---

## Comparison: Original vs. Optimized

| Aspect | Original (Duplicated) | Optimized (Bi-directional) |
|--------|----------------------|--------------------------|
| **Stack layers** | 2× (left + right) | 1× (single instance) |
| **Total nodes** | 24+ (10 per side + MUX inputs) | 8 (3 layers + MUX/DMUX + boundary + entry/exit) |
| **Resilience links** | Uncontrolled, risk of loops | Controlled via `allowedInputs` metadata |
| **Animation path** | Duplicated flow paths | Single integrated path |
| **Modification** | Update both sides | Update once |
| **Resilience scenario** | "Right side" activates | Fallback links with specific products activate |
| **Visual clarity** | Complex, many crossing links | Clean, hierarchical |
| **Boundary encapsulation** | Hard to group | Easy: wrap stack in boundary type "boundary" |

---

## Advanced: Extending the Pattern

### Add More Layers
Simply add more converter nodes to the stack:
```
MUX → SW → FW → RT → IDS → CONTENT-FILTER → DMUX
```
Each layer's converter mappings output to the next layer.

### Add Conditional Routing
Use `converter` type with `converterBlock` to stop upstream tracing during certain scenarios:
```
{
  "type": "converter",
  "converterBlock": true,  // When a conversion happens, stop tracing upstream
  "converterMappings": [...]
}
```

### Use Boundary Summarization
Enable **Dynamic Zoom** + **Boundary Summary** in Thunder Star to automatically hide internal stack details when zoomed out, showing only the boundary "Park PK7 Stack" node.

---

## Next Steps

1. **Load the example** into Thunder Star
2. **Enable Flow Animation** to visualize the bi-directional flow
3. **Inspect each converter** to understand the product mappings
4. **Test the design**: Try modifying converter mappings and re-running simulation
5. **Adapt to your network**: Replace product types and layer names with your infrastructure

## Reference: Node Types in Thunder Star

- **`source`** - Entry point (e.g., "Data In")
- **`sink`** - Exit point (e.g., "Destination")
- **`multiplexer`** - Bundles multiple inputs with metadata
- **`demultiplexer`** - Splits outputs based on allowed inputs
- **`converter`** - Maps incoming product IDs to outgoing ones (the core of this pattern)
- **`boundary`** - Encapsulates internal nodes for hierarchy and summary views

---

## Troubleshooting

**Q: Traffic not flowing as expected?**
A: Check converter mappings. The output product type of one node must match the input expectation of the next converter.

**Q: Resilience traffic looping forever?**
A: Verify `allowedInputs` on resilience links. Each link should only accept specific product types, preventing uncontrolled loops.

**Q: Can't see details when zoomed out?**
A: Enable `Dynamic Zoom` toggle in Node Tools panel. When combined with boundary nodes, internal details will auto-hide at certain zoom levels.

**Q: How do I export this for sharing?**
A: Click `File` → `Export JPG` to save as image, or `File` → `Save` to download the JSON for backup/sharing with your team.
