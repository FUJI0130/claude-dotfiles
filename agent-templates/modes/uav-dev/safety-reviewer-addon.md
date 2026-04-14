# UAV開発固有の安全性レビュー

## Flight Safety Checks

### Failsafe
- Communication timeout triggers failsafe (hover/land)
- Sensor failure handled gracefully
- Unknown state → safe fallback

### Geofence
- Waypoints validated against geofence
- Altitude limits enforced
- RTL point within operational area

### State Machine
- All transitions explicit and validated
- No unreachable states
- Emergency transitions always available

## Memory Safety Checks（C++固有）

### Smart Pointer Usage
- No raw `new`/`delete` (use smart pointers)
- Array bounds checked
- No uninitialized variables
- RAII for resources

### Leak Detection
```bash
# Valgrind (simulation)
valgrind --leak-check=full ./node

# AddressSanitizer (build flag)
colcon build --cmake-args -DCMAKE_CXX_FLAGS="-fsanitize=address"
```

## Real-time Safety Checks

- No `new`/`malloc` in control loops
- No blocking I/O in callbacks
- No unbounded loops
- Timeout on all waits

## When to Run

**Always review:**
- Flight control code changes
- Communication handlers
- Mission execution logic
- State machine modifications
- External input processing

**Immediately review:**
- After flight anomaly
- After crash/incident
- Before hardware testing
