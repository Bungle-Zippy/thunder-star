# Modeling Device Maintenance & Failures

## Updated Design: Individual Device Visibility

The redesigned topology now shows **individual device instances** (2 switches, 2 firewalls, 2 routers) so you can model what happens when a device goes down for maintenance or fails.

## Architecture at a Glance

```
Data In → Entry MUX → [Layer 1 DMUX distributes to switches]
                           ↓
                    [SW1] [SW2]  ← Individual devices visible
                           ↓
         [Layer 2 DMUX distributes to firewalls]
                ↓                     ↓
             [FW1]                 [FW2]
                ↓                     ↓
             [RT1] ↔ [RT2]  ← Cross-connected routing
                           ↓
         [Layer 3 MUX bundles outputs] → Exit DMUX → Destination

RESILIENCE PATHS (Amber dashed):
  If FW layer down: [SW1/SW2]→bypass→[RT1/RT2]
```

## Node Structure

### Entry/Exit
- **Data In** (source): Raw incoming traffic
- **Entry MUX**: Bundles traffic with type tag `inbound_traffic`
- **Destination** (sink): Final exit point

### Layer 1: Switch Layer (Individual Devices)
- **PK7-SD1-SW4** (Switch device 1)
  - Status: `online/offline` (toggle for maintenance)
  - Output: `sw_out_1`
- **PK7-SD1-SW3** (Switch device 2)
  - Status: `online/offline` (toggle for maintenance)
  - Output: `sw_out_2`
- **L1 DMUX**: Distributes inbound traffic to both switches (demultiplexer)

### Layer 2: Firewall Layer (Individual Devices)
- **PK7-SD1-FW1** (Firewall device 1)
  - Status: `online/offline` (toggle for maintenance)
  - Accepts: `sw_out_1`, `sw_out_2`
  - Output: `fw_out_1`
- **PK7-SD1-FW2** (Firewall device 2)
  - Status: `online/offline` (toggle for maintenance)
  - Accepts: `sw_out_1`, `sw_out_2`
  - Output: `fw_out_2`
- **L2 DMUX**: Distributes switch output to both firewalls

### Layer 3: Routing Layer (Individual Devices)
- **PK7-CE-RTR1** (Router device 1)
  - Status: `online/offline` (toggle for maintenance)
  - Accepts: `fw_out_1`, `fw_out_2`
  - Output: `rt_out_1`
- **PK7-CE-RTR2** (Router device 2)
  - Status: `online/offline` (toggle for maintenance)
  - Accepts: `fw_out_1`, `fw_out_2`
  - Output: `rt_out_2`
- **L3 MUX**: Bundles routing outputs back to exit

### Resilience Bypass Nodes (Standby Mode)
- **SW1→RT bypass** (orange, standby mode)
  - Activates if FW layer unavailable
  - Routes: `sw_out_1 → rt_resilience_1`
- **SW2→RT bypass** (orange, standby mode)
  - Activates if FW layer unavailable
  - Routes: `sw_out_2 → rt_resilience_2`

## How to Model Maintenance

### Scenario 1: Take SW4 Down for Maintenance

1. **Click on node** `PK7-SD1-SW4`
2. **Inspector panel** (right) → find `Status` field
3. **Change from** `online` **to** `offline`
4. **Enable Flow Animation** to see traffic shift

**Expected behavior:**
- Traffic redirects to `SW3` (the other switch)
- Animation particles now flow: Data In → MUX → SW3 → FW1/FW2 → RT1/RT2 → Destination
- `SW4` is grayed out and marked offline

### Scenario 2: FW1 Down (Firewall Maintenance)

1. **Click on node** `PK7-SD1-FW1`
2. **Inspector** → `Status` → change to `offline`
3. **Enable Flow Animation**

**Expected behavior:**
- Traffic from switches now only goes to `FW2`
- Both switches can reach `FW2` (their converter mappings include `→fw_out_2`)
- All traffic flows through single firewall during maintenance window

### Scenario 3: Network Outage - FW Layer Completely Down

1. **Click on node** `PK7-SD1-FW1` → `offline`
2. **Click on node** `PK7-SD1-FW2` → `offline`
3. **Enable Flow Animation**

**Expected behavior:**
- Primary path blocked (all firewalls offline)
- Traffic automatically routes through **resilience bypass paths** (amber colored)
- Traffic flows: Data In → MUX → SW1/SW2 → **SW→RT bypass** → RT1/RT2 → Destination
- Bypasses firewall layer entirely during the outage

### Scenario 4: Router Maintenance

1. **Click on node** `PK7-CE-RTR1` → `offline`
2. **Enable Flow Animation**

**Expected behavior:**
- `RT1` is grayed out
- All routing traffic now flows through `RT2` only
- Both firewalls can reach `RT2` (converter mappings: `→rt_out_2`)

---

## Key Maintenance Patterns

| Scenario | Action | Result |
|----------|--------|--------|
| **Single device maintenance** | Set 1 device to `offline` | Traffic redistributes to peer device |
| **Layer outage** | Set both devices in a layer to `offline` | Traffic takes resilience bypass path |
| **Cascading failure** | Stack of devices offline | Animation shows loss of service (no particles flowing) |
| **Asymmetric failure** | Only SW1 data can reach FW2 | Complex routing paths shown visually |

---

## Converter Mappings Explained

Each device's converter mappings show how it transforms traffic:

### Switch Devices
```
n_sw_1 mappings:
  "inbound_traffic→sw_out_1"
  
↳ Meaning: Any inbound_traffic entering SW1 becomes sw_out_1
  (tagged for firewall layer to identify its source)
```

### Firewall Devices
```
n_fw_1 mappings:
  "sw_out_1→fw_out_1"
  "sw_out_2→fw_out_1"
  
↳ Meaning: Both SW1 and SW2 outputs are processed by FW1
  and output as fw_out_1 (combined/load-balanced)
```

### Router Devices
```
n_rt_1 mappings:
  "fw_out_1→rt_out_1"
  "fw_out_2→rt_out_1"
  
↳ Meaning: Both FW1 and FW2 outputs reach RT1
  and are routed as rt_out_1
```

### Resilience Bypass
```
n_sw_1_resilience mappings:
  "sw_out_1→rt_resilience_1"
  
↳ Meaning: When firewall layer is down, SW1 output
  bypasses directly to routing layer via rt_resilience_1 product type
```

---

## Advanced: Monitoring During Maintenance

### Use "Watch" Mode to Track Traffic

1. **Click on a router device** while animation is running
2. **Right-click** → `Watch upstream traffic` (context menu)
3. **Top-right** will show `watch-traffic` mode active
4. **Right-click again** → `View watched traffic changes`

This shows you exactly which products are flowing upstream before they reach this node.

### Inspect Individual Links

1. **Click on any link** (the colored lines connecting nodes)
2. **Inspector shows:**
   - `Label`: Product type flowing on this link (e.g., `sw_out_1`)
   - `Stroke color**: Shows link category (green=inbound, blue=primary, orange=resilience)
   - `Allowed inputs`: Which product types can use this link

---

## Comparing with Original Design

| Aspect | Original (Duplicated) | New (Individual Devices) |
|--------|----------------------|--------------------------|
| **Visibility** | 2× stacks = hard to see individual device impact | Each device shown individually |
| **Maintenance simulation** | Not clear which device is taken down | Click device → set `offline` → see reroute |
| **Device count** | 24+ nodes (full duplication) | 12 nodes (individual + distribution) |
| **Resilience paths** | Implicit, risky cross-links | Explicit, controlled bypass nodes |
| **Animation** | Flows both ways, confusing | Clear primary + fallback paths |
| **Inspection** | Hard to access individual device state | Click any device to inspect/modify status |

---

## Tips for Using the Design

1. **Color coding helps:**
   - 🟦 **Blue**: Switch & Firewall devices (processing layers)
   - 🟩 **Teal**: Router devices (final routing layer)
   - 🟪 **Purple**: Multiplexers (bundle inputs)
   - 🟠 **Orange**: Demultiplexers (split outputs) + Resilience paths

2. **Change status without losing links:**
   - You only change the `status` field (online/offline)
   - All links stay connected; traffic just reroutes
   - Animation still runs; particles find active paths

3. **Load balancing is visible:**
   - With animation on, watch particles split 50/50 to SW1 and SW2
   - If SW1 goes offline, all particles shift to SW2
   - This shows load distribution, a key network property

4. **Export your scenarios:**
   - Take down SW1, save as `park-pk7-sw-maint.json`
   - Take down FW layer, save as `park-pk7-fw-outage.json`
   - Create a library of maintenance plans your team can reference

---

## Next Steps

1. **Load the updated topology** into Thunder Star
2. **Enable Flow Animation** with particle limit 30-50
3. **Try Scenario 1**: Take SW4 offline, observe traffic rerouting
4. **Try Scenario 3**: Take both firewalls offline, observe resilience bypass activation
5. **Export and save** different maintenance scenarios
6. **Share with team** as visual maintenance runbooks

This approach turns abstract maintenance planning into a **visual, interactive simulation** that everyone can understand!
