# UAV開発固有のアーキテクチャ知識

## Common Patterns

### ROS2
- Lifecycle nodes for managed startup
- Component composition
- QoS profiles for reliability

### PX4 Integration
- uXRCE-DDS bridge
- Offboard control pattern
- Mission/command interface

## Project-Specific Architecture

UAV flight control stack:

### Current Architecture
- **Flight Controller**: PX4 on Pixhawk (NuttX RTOS)
- **Companion Computer**: CM5 running ROS2 Jazzy (Ametori)
- **Communication**: uXRCE-DDS bridge (PX4 ↔ ROS2)
- **GCS**: Karas (Android) via MAVLink
- **Simulation**: Panda3D + PX4 SITL

### Key Design Decisions
1. **Offboard Control**: ROS2 nodes send trajectory setpoints to PX4
2. **State Machine**: Explicit flight state management with failsafe
3. **QoS Settings**: BestEffort + TransientLocal for PX4 topics
4. **Coordinate Transform**: NED (PX4) ↔ ENU (ROS2) conversion
5. **Separation of Concerns**: Mission planning separate from flight control

## Safety Architecture

- Communication timeout → failsafe (hover/land)
- Geofence violation → RTL
- Sensor failure → graceful degradation
- Unknown state → safe fallback

**Remember**: Good architecture enables safe, reliable flight. Prioritize safety and predictability over features.

## ADR Example（UAV向け）

```markdown
# ADR-001: Use uXRCE-DDS for PX4-ROS2 Communication

## Context
Need reliable communication between PX4 flight controller and ROS2 companion computer.

## Decision
Use uXRCE-DDS bridge with BestEffort QoS.

## Consequences
### Positive
- Official PX4 support
- Low latency (<5ms)
- Built-in message definitions

### Negative
- Limited message throughput
- QoS must match exactly

## Status
Accepted
```
