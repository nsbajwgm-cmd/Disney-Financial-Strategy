% Disney-inspired financial strategy visualizations.
% All data and relationships are hypothetical, not Disney internal data.
clear; close all; clc;
out = fullfile(fileparts(mfilename('fullpath')), 'matlab_figures');
if ~exist(out, 'dir'), mkdir(out); end
colors = [0.075 0.43 0.53; 0.86 0.45 0.26; 0.44 0.34 0.65];
CF = [30 35 30; 45 45 40; 55 55 50];
labels = {'Low','Base','High'};
rates = linspace(0.05,0.25,101);
values = zeros(3,numel(rates));
for k=1:3
    for t=1:3
        values(k,:) = values(k,:) + CF(k,t)./(1+rates).^t;
    end
    values(k,:) = values(k,:) - 100;
end
f=figure('Color','w','Position',[100 100 900 550]); hold on;
for k=1:3
    plot(100*rates,values(k,:),'LineWidth',2.3,'Color',colors(k,:));
end
yline(0,'--k'); grid on;
xlabel('Discount rate (%)'); ylabel('NPV');
title('Discount-rate sensitivity | Hypothetical');
legend(labels,'Location','best');
saveas(f,fullfile(out,'01_npv_sensitivity.png'));

v=-100+sum(CF./(1.1).^(1:3),2);
f=figure('Color','w','Position',[100 100 900 550]);
b=bar(v,'FaceColor','flat'); b.CData=colors;
set(gca,'XTick',1:3,'XTickLabel',labels); yline(0,'--k'); grid on;
ylabel('NPV'); title('Investment scenarios | Discount rate 10%');
for k=1:3, text(k,v(k),sprintf(' %.2f',v(k)),'VerticalAlignment','bottom'); end
saveas(f,fullfile(out,'02_scenario_comparison.png'));

f=figure('Color','w','Position',[100 100 900 550]);
axis equal off; xlim([-1.5 1.5]); ylim([-1.4 1.4]); hold on;
theta=pi/2-(0:4)*2*pi/5; x=cos(theta); y=sin(theta);
names={'Creative intent','Production','Distribution','Cash recovery','Reinvestment'};
for k=1:5
    n=mod(k,5)+1;
    quiver(0.82*x(k)+0.18*x(n),0.82*y(k)+0.18*y(n), ...
        0.63*(x(n)-x(k)),0.63*(y(n)-y(k)),0,'Color',[.4 .5 .6],'LineWidth',2);
end
scatter(x,y,1300,repmat(colors(1,:),5,1),'filled');
for k=1:5, text(1.22*x(k),1.22*y(k),names{k},'HorizontalAlignment','center'); end
title('Capital reinvestment cycle | Proposed model');
saveas(f,fullfile(out,'03_capital_cycle.png'));

q=10:5:100; synthetic=2+0.75*q+8*sin(0.7*q);
f=figure('Color','w','Position',[100 100 900 550]);
scatter(q,synthetic,55,colors(1,:),'filled'); hold on;
plot([0 100],[2 77],'--','Color',colors(2,:),'LineWidth',2);
grid on; xlabel('Assumed creative score'); ylabel('Synthetic NPV');
title('Creativity and NPV | Synthetic relationship');
saveas(f,fullfile(out,'04_creativity_scatter.png'));

f=figure('Color','w','Position',[100 100 900 550]);
b=barh([55 30 15],'FaceColor','flat'); b.CData=colors;
set(gca,'YTick',1:3,'YTickLabel',{'Established IP','Growth','Experiments'});
xlabel('Budget units'); title('Illustrative portfolio allocation'); grid on;
saveas(f,fullfile(out,'05_portfolio.png'));

[Q,I]=meshgrid(0:5:100,50:5:200);
Z=-I+I.*((.28+.003*Q)/1.1+(.30+.003*Q)/1.1^2+(.25+.003*Q)/1.1^3);
f=figure('Color','w','Position',[100 100 900 550]);
surf(Q,I,Z); shading interp; colorbar; grid on; view(40,28);
xlabel('Assumed creative score'); ylabel('Initial investment'); zlabel('NPV');
title('Integrated strategy surface | Hypothetical model');
saveas(f,fullfile(out,'06_integrated_surface.png'));
