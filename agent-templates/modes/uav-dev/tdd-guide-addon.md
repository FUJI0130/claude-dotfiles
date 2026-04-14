# UAV開発固有のTDD

## 対象言語

C++/ROS2 プロジェクト向け

## Test Types

### Unit Tests (GTest)
- Individual functions/classes
- Mock external dependencies
- Fast execution

```cpp
TEST(TrajectoryPlanner, CalculatesValidPath) {
    TrajectoryPlanner planner;
    auto path = planner.calculate(start, goal);

    EXPECT_FALSE(path.empty());
    EXPECT_EQ(path.front(), start);
    EXPECT_EQ(path.back(), goal);
}
```

### Integration Tests (launch_testing)
- Node communication
- Topic/service interaction
- QoS verification

### SITL Tests
- Flight logic verification
- Mission execution
- Failsafe behavior

## Build & Test Commands

```bash
# Run tests
colcon test --packages-select <package>

# Coverage report
colcon test --packages-select <package> --cmake-args -DCMAKE_CXX_FLAGS="--coverage"
```

## Edge Cases to Test（UAV固有）

- Null/empty inputs
- Boundary values
- Timeout conditions
- Communication failures
- State transitions
- Failsafe triggers

## Coverage Target: 80%+
