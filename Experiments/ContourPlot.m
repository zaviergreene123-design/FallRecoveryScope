%Heat map
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'Model'))
BalanceParams %Obtain the initialized parameters

Percents = (100:-10:50);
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
hold off