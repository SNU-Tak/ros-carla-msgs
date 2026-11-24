# ros-carla-msgs

CARLA ROS message and service definitions (`carla_msgs`) used by the CARLA SNU Taxi
project together with the companion `carla-ros-bridge` repository.

Derived from [carla-simulator/ros-carla-msgs](https://github.com/carla-simulator/ros-carla-msgs)
@ `081fdcd` (1.3.0, MIT). See `LICENSE`.

## Changes vs upstream

- `CarlaEgoVehicleControl`: new `rear_steer` field (-1..1) for rear-wheel steering.
- New `CarlaSpeedometer` (stamped speed, published by `sensor.pseudo.speedometer`).
- New `CarlaWheelOdometry` (per-wheel angular rate, steer angle and radius, published
  by `sensor.pseudo.wheel_odom`).

Because `CarlaEgoVehicleControl` gained a field, these messages are not wire-compatible
with upstream `carla_msgs`; build the bridge and every consumer against this package.

## Build

```bash
source /opt/ros/humble/setup.bash
colcon build --symlink-install --packages-select carla_msgs
```
