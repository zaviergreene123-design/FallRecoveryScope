%Neural Delay vs. Peak Lean Angle After a Shove
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'Model'))
BalanceParams %Obtain the initialized parameters

safes = zeros(numel(taus), numel(push));
figure
hold on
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
    plot(PlotTaus, PeakThetas, '-o', 'DisplayName',num2str(push(i)) + " N*m",'Color',colors(i,:),"LineWidth",1.5)
    hold on
    xlabel("Neural Delay (ms)")
    ylabel("Max Lean Angle (Degrees)")
    title("Neural Delay vs. Peak Lean Angle After a Shove")
    lgd = legend;
    lgd.Title.String = "Shove";
end
hold off




%Neural Delay vs. Maximum Shove Torque At 150ms Reaction Time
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




%Percent of Max Recovery Used vs. Maximum Push Recovery Graph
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
title("Percent of Max Recovery Used vs. Maximum Shove Torque")
set(gca, 'XDir', 'reverse')
hold off




%Heat map
TotPushMaxes = [];
for j = 1:numel(delays)
    TotBaseSafe = [];
    for i = 1:numel(push)
        BaseSafe = [];
        Upper_BoundCop = Upper_Bound;
        Lower_BoundCop = Lower_Bound;
        for l = 1:6
            [~, fell] = Pendulum(delays(j), push(i),Lower_BoundCop,Upper_BoundCop);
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
TotPushMaxes = [TotPushMaxes; sum(TotBaseSafe,1)];
end



M = zeros(numel(Percents),numel(delays));

for k = 1:numel(Percents)
    for j = 1:numel(delays)
        count = TotPushMaxes(j,k);
        if count > 0
            M(k,j) = push(count);
        end
    end
end
figure
hold on
contourf(delays *1000, Percents, M)
xlabel("Neural Delay (ms)")
ylabel("Ankle Strength (% of Baseline)")
title("Heat Map Displaying Maximum Shove Recovery Amongst Groups of Different Ankle Strength and Neural Delay")
c = colorbar;
c.Label.String = "Maximum Push Recovery (N*m)";