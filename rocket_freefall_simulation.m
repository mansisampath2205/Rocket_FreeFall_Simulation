%Constants
g = 9.81; %Acceleration due to gravity in (m/s^2)
m = 1; %Mass in (Kg)

%Initial Conditions 
h0 = 100; %Initial Height in (m)
v0 = 0; %Initial Velocity in (m/s);
Y0 = [h0,v0];

%Time Parameters 
t = 0:10; 

%ODE
[T,Y] = ode45(@(t,Y) rocketdynamics(t,Y,g), t, Y0);

%Results
height = Y(:,1);
velocity = Y(:,2);

%Plotting for Height
subplot(2,1,1)
plot(T,height);
xlabel('Time(s)')
ylabel('Height(m)')
title('Rocket Free Fall- Height vs Time')
grid on

%Plotting for Velocity
subplot(2,1,2)
plot(T,velocity)
xlabel('Time(s)')
ylabel('Velocity(m/s)')
title('Rocket Free Fall- Velocity vs Time')
grid on




