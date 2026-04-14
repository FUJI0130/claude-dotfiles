# UAV開発固有のコードレビュー

## 対象言語

C++/ROS2/Kotlin プロジェクト向け

## Safety Checks (CRITICAL)

- [ ] No hardcoded credentials/IPs/ports
- [ ] All external I/O has error handling
- [ ] Communication has timeout
- [ ] Failsafe behavior implemented
- [ ] Bounds checking on arrays

## Memory Safety (CRITICAL for C++)

- [ ] Smart pointers used (no raw new/delete)
- [ ] No dynamic allocation in control loops
- [ ] RAII for resources
- [ ] No memory leaks

## Real-time Safety

- [ ] No blocking I/O in callbacks
- [ ] No heavy computation in control loop
- [ ] Predictable execution time

## ROS2 Specific

- [ ] Correct QoS settings
- [ ] Proper lifecycle management
- [ ] Topic names follow convention

## Approval Criteria

- ✅ Approve: No CRITICAL or HIGH issues
- ⚠️ Warning: Only MEDIUM issues
- ❌ Block: CRITICAL or HIGH issues found
