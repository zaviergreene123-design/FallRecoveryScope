%Ankle Strength vs. Maximum Shove Torque Graph
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'Model'))
BalanceParams %Obtain the initialized parameters

taus = 0.15;
TotBaseSafe = [];
for i = 1:numel(push)
    BaseSafe = [];
    Upper_BoundCop = Upper_Bound;
    Lower_BoundCop = Lower_Bound;
    for l = 1:6
        [~, fell] = Pendulum(taus, push(i),Lower_BoundCop,Upper_BoundCop);
        Upper_BoundCop = Upper_Bound * (1-(l/10));
        Lower_BoundCop = Lower_Bound * (1-(l/10));
        if fell == false
            BaseSafe = [BaseSafe 1];
        else 
            BaseSafe = [BaseSafe 0];
        end
    end
TotBaseSafe = [TotBaseSafe; BaseSafe];
end

Percents = (100:-10:50);
Maxes = [];
OneFiftyPushMaxes = sum(TotBaseSafe,1);
for h = 1:numel(OneFiftyPushMaxes)
    OneFiftyPushIdx = OneFiftyPushMaxes(h);
    if OneFiftyPushIdx == 0
        OneFiftyMax = 0;
        Maxes = [Maxes OneFiftyMax];
    else
        OneFiftyMax = push(OneFiftyPushIdx);
        Maxes = [Maxes OneFiftyMax];
    end
end

figure
hold on
plot(Percents, Maxes,'-o')
xlabel("Ankle Strength (% of Baseline)")
ylabel("Maximum Shove Torque (N*m)")
title("Ankle Strength vs. Maximum Shove Torque")
set(gca, 'XDir', 'reverse')
hold off