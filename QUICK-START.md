# Quick Start: Load & Explore the Bi-directional Stack Example

## Files Created

1. **`park-pk7-bidirectional-optimized.json`** — Complete example topology with:
   - Single service stack (3 converter layers)
   - Entry/exit multiplexer and demultiplexer
   - Resilience cross-links with controlled metadata
   - Boundary encapsulation
   - Detailed comments on each node and link

2. **`BIDIRECTIONAL-STACK-GUIDE.md`** — Full implementation documentation

## 🚀 Load the Example in 60 Seconds

### Step 1: Open Thunder Star
```
Open: thunder-star-grouping.html in your browser
```

### Step 2: Load the Topology
- Click **`File`** menu (top bar)
- Select **`Load`**
- Choose **`park-pk7-bidirectional-optimized.json`**
- Canvas auto-fits to show the full diagram

### Step 3: Enable Animation
- Click **`Node Tools`** (left panel hamburger)
- Click **`Flow Animation`** to toggle on
- Increase **`Particle limit`** slider to ~40
- Watch colored particles flow through the stack

## 📊 What You'll See

```
    Data In  →  Entry MUX  →  [Stack LV 1-3]  →  Exit DMUX  →  Destination
                                    ↑ ↓
                            Resilience Paths
                            (Amber colored)
```

- **Green**: Inbound/outbound primary traffic paths
- **Blue**: Main stack processing (converter outputs)
- **Amber**: Resilience bypasses and fallback routes
- **Dashed resilience**: Controlled via `allowedInputs` metadata to prevent loops

## 🔍 Inspect to Learn

### Click on a Node (e.g., "Switch Layer")
- **Type**: Shows `converter`
- **Converter Mappings** field shows:
  ```
  inbound_traffic→sw_processed
  fw_processed→outbound_sw
  rt_processed→sw_resilience
  ```
  This is how one node handles inbound, normal processing, and resilience inputs!

### Click on a Resilience Link (Amber)
- Shows `allowedInputs` metadata (e.g., `["outbound_sw"]`)
- This prevents traffic from looping wrong ways
- Only specific product types can use that link

## 💡 Key Insight: Why This Works

| Original Problem | Solution Used |
|---|---|
| Duplicate stack taking up space | Single converter nodes with multiple mappings |
| Resilience loops risk | `allowedInputs` metadata constrains each link |
| Complex crisscrossing | Clean MUX → Stack → DMUX hierarchy |
| Hard to maintain | One stack to modify, not two |

## ✏️ Try Modifying

### Change a Converter Mapping
1. Select "Switch Layer" node
2. In Inspector panel, find "Converter Mappings"
3. Change `inbound_traffic→sw_processed` to `inbound_traffic→sw_v2`
4. Watch animation update to reflect the new product type

### Add a New Layer
1. Add a node (Node Tools → Add node)
2. Set type to `converter` 
3. Add mappings connecting it between Firewall and Routing
4. Connect with links
5. Use `allowedInputs` on any resilience paths

## 🎯 Next Steps

1. **Study the guide**: Read `BIDIRECTIONAL-STACK-GUIDE.md` for detailed explanation
2. **Explore features**: Try Dynamic Zoom, Boundary Summary, Watch modes (right-click nodes)
3. **Customize**: Adapt the node labels, colors, and converter mappings to match your real network
4. **Export**: Use `File` → `Export JPG` to share diagrams, or `File` → `Save` to backup JSON

## ❓ Common Questions

**Q: Why not just two separate stacks?**
A: This design reduces clutter (12 vs. 3 nodes), halves maintenance work, and makes resilience logic explicit via metadata instead of implicit in layout.

**Q: How do I know which product types to use?**
A: Start simple: `inbound_traffic`, `processed`, `resilience_out`. Then grow based on your actual signal types (e.g., `main_video`, `backup_video`, `metadata`).

**Q: Can I add more than 3 layers?**
A: Yes! Just add more converters with appropriate input/output mappings. The pattern scales.

**Q: What if I need conditional behavior?**
A: Use `converterBlock: true` on a converter node to stop upstream tracing when a conversion occurs, creating branching behavior.

---

**Ready to dive in? Load the JSON file now and enable Flow Animation to see it in action!**
