# Quick Reference: Individual Devices Design

## Load & Test in 5 Minutes

### Step 1: Load the Updated Topology
1. Open Thunder Star: `thunder-star-grouping.html`
2. Click **File** → **Load**
3. Select **`park-pk7-bidirectional-optimized.json`** (updated version)
4. Click **Fit** to auto-frame the canvas

### Step 2: Enable Animation
1. Click **Node Tools** (left hamburger)
2. Find **Flow Animation** section
3. Toggle animation **ON**
4. Set **Particle limit** to `40`
5. Watch colorful particles flow through the network!

---

## What You'll See

```
GREEN particles:   Enter at Data In → pass through MUX → pass through switches
BLUE particles:    Exit switches → pass through firewalls  
TEAL particles:    Exit firewalls → pass through routers
GOLD particles:    Exit routers → reach Destination

BRANCHING:
  - Particles split at L1 DMUX to reach both switches (50/50 load)
  - Particles recombine at firewalls (both switches → single firewall)
  - Particles split again at L3 MUX/routers
```

---

## Test Scenario 1: Device Down for Maintenance

### Simulate SW4 (Switch) Maintenance

1. **Click on** `PK7-SD1-SW4` node (left switch device)
2. **Right panel (Inspector)** → scroll down → find **`Status`** field
3. **Change** from `online` to `offline`
4. **Watch the animation:**

**Before:**
```
Data → MUX → [50% to SW4] [50% to SW3]
              ↓             ↓
              FW1/FW2 layer
```

**After SW4 offline:**
```
Data → MUX → [100% to SW3]
                ↓
              FW1/FW2 layer
```

✅ All particles now route through SW3 only!

---

## Test Scenario 2: Firewall Layer Down

### Simulate Complete FW Maintenance

1. **Click on** `PK7-SD1-FW1` → Inspector → Status → `offline`
2. **Click on** `PK7-SD1-FW2` → Inspector → Status → `offline`
3. **Watch the animation:**

**Expected:**
- Particles coming from switches get stuck (red particle trail)
- BUT: The **amber-colored resilience bypass links** activate
- Particles now flow: Switches → **SW→RT bypass nodes** → Routers directly
- Destination still receives traffic!

This shows the **resilience layer in action**—when primary path fails, bypass kicks in.

---

## Test Scenario 3: Full Service Disruption

### Simulate All Routers Down

1. **Click on** `PK7-CE-RTR1` → Status → `offline`
2. **Click on** `PK7-CE-RTR2` → Status → `offline`
3. **Watch:**

**Result:**
- All paths blocked
- Particles accumulate at routers but can't exit
- Animation shows **all access routes are down** (visual breakdown)
- This is the recovery scenario: IT team would bring routers back online

---

## Inspect Node Details

### See Converter Mappings

1. **Click on** any blue/teal device node (switch, firewall, router)
2. **Right panel → Inspector panel** shows:
   - **Node Type**: `converter`
   - **Converter Mappings**: Shows input → output transformations
   
**Example: PK7-SD1-FW1**
```
Converter Mappings:
  sw_out_1→fw_out_1
  sw_out_2→fw_out_1
```
Translation: "Both switch outputs become fw_out_1 (processed and bundled)"

### See Link Details

1. **Click on** any colored line (link) between nodes
2. **Inspector shows:**
   - **Label**: Product type on this link
   - **Stroke**: Color indicates purpose
   - **Allowed inputs**: Which products can use this link (resilience control)

---

## Node Reference

| Node | Color | Role | Maintenance Action |
|------|-------|------|-------------------|
| Data In | 🟢 Green | Entry source | N/A (always active) |
| Entry MUX | 🟪 Purple | Bundles traffic | N/A (always active) |
| PK7-SD1-SW4 | 🟦 Blue | Switch layer | Set `status: offline` |
| PK7-SD1-SW3 | 🟦 Blue | Switch layer | Set `status: offline` |
| L1 DMUX | 🟠 Orange | Distributes to switches | N/A (always active) |
| PK7-SD1-FW1 | 🟦 Blue | Firewall layer | Set `status: offline` |
| PK7-SD1-FW2 | 🟦 Blue | Firewall layer | Set `status: offline` |
| L2 DMUX | 🟠 Orange | Distributes to firewalls | N/A (always active) |
| PK7-CE-RTR1 | 🟩 Teal | Routing layer | Set `status: offline` |
| PK7-CE-RTR2 | 🟩 Teal | Routing layer | Set `status: offline` |
| L3 MUX | 🟪 Purple | Bundles router outputs | N/A (always active) |
| SW1→RT bypass | 🟧 Orange + standby | Resilience path | Activates automatically when FW down |
| SW2→RT bypass | 🟧 Orange + standby | Resilience path | Activates automatically when FW down |
| Destination | 🟦 Blue | Exit sink | N/A (always active) |

---

## Animation Tips

### Set Particle Limit for Different Views

- **Low (5-10)**: Clear, easy to trace
- **Medium (20-30)**: Normal simulation
- **High (50+)**: Dense traffic visualization
- **Very High (100+)**: See congestion patterns

### Use "Watch" to Track Products

1. Right-click any device node
2. Select **`Watch upstream traffic`**
3. See which products are arriving at this node
4. Top bar shows **`watch-traffic`** mode active

### Export Scenarios

1. Set up a maintenance scenario (devices offline)
2. Click **File** → **Copy JSON**
3. Save to file with name like:
   - `park-maintenance-sw4.json` (switch in maintenance)
   - `park-outage-fw-layer.json` (firewall layer down)
   - `park-resilience-active.json` (bypass paths active)
4. Share with team as visual runbooks

---

## Troubleshooting

| Problem | Cause | Solution |
|---------|-------|----------|
| Particles not flowing at all | All devices offline | Set at least one device per layer to `online` |
| Particles stuck at node | No outbound links available | Check if all connected devices are offline; bring one back online |
| Can't find a node | Node is very small or off-screen | Click **Fit** button to frame all content |
| Status field not visible | Inspector panel collapsed | Click node again to refresh inspector, or close/reopen panel |
| Animation very slow | Particle limit too high | Reduce particle limit slider in Node Tools |

---

## Key Differences: Before & After

### Before (Duplicated Stack)
❌ 24+ nodes total  
❌ Unclear which device is which  
❌ Maintenance impact hard to visualize  
❌ Resilience loops risky  

### After (Individual Devices)
✅ 12 nodes (cleaner)  
✅ Each device labeled with real names (PK7-SD1-SW4, etc.)  
✅ Set any device to offline → see rerouting in real-time  
✅ Resilience paths explicit and controlled  

---

## It's Ready to Use!

**3-minute quick demo:**

1. Load JSON
2. Enable animation
3. Take SW4 offline
4. Watch Destination still receives traffic (via SW3)
5. Restore SW4
6. Take both firewalls offline
7. Watch resilience bypass activate (amber paths)
8. Bring everything back online

This is your **interactive maintenance simulator**! 🚀
