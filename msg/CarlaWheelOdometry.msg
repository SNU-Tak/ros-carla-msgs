#
# Per-wheel encoder readings synthesized from ground-truth vehicle motion
# (ideal rolling, no slip). Published by sensor.pseudo.wheel_odom.
#
# Wheel order follows carla.VehicleWheelLocation: FL, FR, RL, RR
# (front-left, front-right, rear-left, rear-right).
#
std_msgs/Header header
float64[] wheel_omega  # wheel angular rate [rad/s], forward rolling positive
float64[] wheel_steer  # physics steer angle of each wheel [rad], left positive
float64[] wheel_radius # wheel radius [m] (static; convenience for consumers)
