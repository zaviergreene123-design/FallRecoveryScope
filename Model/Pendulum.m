%Simulink run function
function [peak, fell] = Pendulum(tau, push, Lower_Bound, Upper_Bound)
out = sim('HumanInversePendulum', 'SrcWorkspace', 'current');
if (max(abs(out.theta.Data))) <=89
        fprintf("For the simulated trial (%.2f ms reaction time), the angle peaked at %.2f degrees from a %d N*m torque \n", tau*1000, fix(max(out.theta.Data) * 100) / 100, push)
        peak = max(abs(out.theta.Data));
        fell = false;
else
        fprintf("Trial with reaction time %.2f ms subject has fallen from a %d N*m torque \n", tau*1000, push)
        peak = max(abs(out.theta.Data));
        fell = true;
end
end