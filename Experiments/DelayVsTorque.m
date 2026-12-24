%Neural Delay vs. Maximum Shove Torque At 150ms Neural Delay
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'Model'))
BalanceParams %Obtain the initialized parameters

TotBaseSafe = [];
safes = zeros(numel(taus), numel(push));
colors = parula(numel(push));

for i = 1:numel(push)
    PlotTaus = [];
    PeakThetas = [];
    for j = 1:numel(taus)
        [peak, fell] = Pendulum(taus(j), push(i),Lower_Bound,Upper_Bound);
        if fell == false
            PeakThetas = [PeakThetas peak];
            PlotTaus = [PlotTaus taus(j) * 1000];
            safes(j,i) = 1;
        end
    end
end

NumRecovered = sum(safes,2);
MaxPushes = [];
figure

for m = 1:numel(NumRecovered)
    PushIdx = NumRecovered(m);
    if NumRecovered(m) == 0
        MaxPush = 0;
        MaxPushes = [MaxPushes MaxPush];
    else
        MaxPush = push(PushIdx);
        MaxPushes = [MaxPushes MaxPush];
    end
end
plot(taus*1000,MaxPushes,'-o')
hold on
xlabel("Neural Delay (ms)")
ylabel("Maximum Shove Torque Recovery (N*m)")
title("Neural Delay vs. Maximum Shove Torque")
hold off