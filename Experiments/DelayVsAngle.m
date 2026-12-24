%Neural Delay vs. Peak Lean Angle After a Shove
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'Model'))
BalanceParams %Obtain the initialized parameters

TotBaseSafe = [];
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