% Export a shareable interactive plot. Requires MATLAB R2026a or later.
% Web canvas supports selected plot interactions, not UI callbacks.
fig=figure('Name','Creative Capital Strategy','Color','w');
layout=tiledlayout(fig,2,2);
I=100; q=60; r=.10; beta=.003;
f=@(q,I,r) -I+I.*((.28+beta.*q)./(1+r)+ ...
    (.30+beta.*q)./(1+r).^2+(.25+beta.*q)./(1+r).^3);
[Q,Inv]=meshgrid(linspace(0,100,31),linspace(1,500,31));
ax=nexttile(layout,[1 2]);
surf(ax,Q,Inv,f(Q,Inv,r),'EdgeColor','none');
xlabel(ax,'Creative score'); ylabel(ax,'Investment'); zlabel(ax,'NPV');
title(ax,'Integrated surface'); view(ax,40,28);
ax=nexttile(layout);
x=linspace(0,100,101);
plot(ax,x,f(x,I,r),'LineWidth',2); grid(ax,'on');
xlabel(ax,'Creative score'); ylabel(ax,'NPV');
ax=nexttile(layout);
x=linspace(0,.30,101);
plot(ax,100*x,f(q,I,x),'LineWidth',2); grid(ax,'on');
xlabel(ax,'Discount rate (%)'); ylabel(ax,'NPV');
exportgraphics(fig,'creative_capital_web_canvas.html');
