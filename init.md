I want you to make a mandelbox scale 2 viewer in a single html file.

The mandelbox should be rendered using raymarching.
It should use webgl2.
Surface normals should be calculated using the finite difference method on the DE function.


I want a number input for fov with default 90 degrees
I want a number input for max steps with default 300
I want a number input for the hit threshold with default 0.0001
I want a number input for the iteration count with default 25
I want a number input for the velocity multiplier with default 1.0


I want a number input for the MINRAD2 with default 0.0
I want a number input for the FIXEDRAD2 with default 1.0
I want a number input for the FOLDING_LIMIT with default 1.0
I want a number input for the scale with default 2.0


It should use a blinn phong lighting model. 
The light should be a point light at the camera position.

I want a color input for the specular color with default white
I want a number input for the specular power with default 16

I want a color input for ambient color which will also be used as the background color.
I want hits that took more steps to be closer to the ambient color.
I want a number input for the ambient step power with default 1.0

I want to use the ambient color for exponential distance fog.
I want a number input for the fog power with default 1.0


I want the current camera coordinates and the framerate to be shown in the corner.
All menu settings should be saved in local storage.
The menu should be small and in the corner to not be distracting.
the menu should be collapsable.

There should be 2 camera modes, free look and flight.
All modes should support keyboard/mouse and gamepad controls.
The camera controls should should use quarternions to avoid gimbal lock.
The camera controls should have an optional inertia with number inputs for the inertia amount and inertia decay.

Free look should use wasd/left thumbstick for movement, mouse/right thumbstick for rotation, shift/A button for up, ctrl/B button for down, and QE/triggers for rolling.

Flight should have wasd/left thumbstick for pitch and roll, QE/bumpers for yaw, and shift/trigger for throttle.

Velocity multiplier should able to be increased and decreased with bumpers. Right bumper should multiply the velocity by 2 and left bumper should divide the velocity by 2.


there should be a button for saving the current position and rotation to a list in localStorage that can be clicked on later to go to with a button to delete the saved location.

there should be a button for saving the current color palette and specularity settings to a list in localStorage that can be clicked on later to apply with a button to delete the saved palette.


I want to prevent the camera from going inside the mandelbox. This should be done by checking if the camera is within a certain threshold using DE. The allowed threshold should be determined by the camera's velocity (threshold = min(max_threshold, velocity * velocity_multiplier)). If the camera is within the threshold, the camera should be slowed down (velocity *= 0.9).