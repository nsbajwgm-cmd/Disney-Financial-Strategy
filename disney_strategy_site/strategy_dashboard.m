function strategy_dashboard
% Interactive hypothetical financial model. Run strategy_dashboard.
% Requires MATLAB with uifigure, uiaxes, and uigridlayout.
fig = uifigure('Name','Creative Capital Strategy','Position',[80 80 1200 820]);
root = uigridlayout(fig,[3 1]);
root.RowHeight = {42,105,'1x'};
uilabel(root,'Text','Creative Capital Strategy | Hypothetical model', ...
    'FontSize',20,'FontWeight','bold');
controls = uigridlayout(root,[2 4]);
controls.RowHeight = {25,'1x'};
names = {'Investment I','Creative score q','Discount rate (%)','Sensitivity beta'};
limits = [1 500; 0 100; 0 30; 0 .01];
values = [100 60 10 .003];
sliders = gobjects(1,4);
labels = gobjects(1,4);
for k=1:4
    labels(k)=uilabel(controls,'Text',names{k});
    labels(k).Layout.Row=1;
    labels(k).Layout.Column=k;
    sliders(k)=uislider(controls,'Limits',limits(k,:),'Value',values(k));
    sliders(k).Layout.Row=2;
    sliders(k).Layout.Column=k;
    sliders(k).ValueChangingFcn=@(src,event) update(k,event.Value);
    sliders(k).ValueChangedFcn=@(src,event) update(k,src.Value);
end
plots=uigridlayout(root,[2 3]);
plots.RowHeight={'1.5x','1x'};
ax3=uiaxes(plots);
ax3.Layout.Row=1; ax3.Layout.Column=[1 3];
axq=uiaxes(plots); axq.Layout.Row=2; axq.Layout.Column=1;
axi=uiaxes(plots); axi.Layout.Row=2; axi.Layout.Column=2;
axr=uiaxes(plots); axr.Layout.Row=2; axr.Layout.Column=3;
render();
    function update(k,v)
        values(k)=v;
        render();
    end
    function z=calc(q,I,r)
        beta=values(4);
        z=-I+I.*((.28+beta.*q)./(1+r)+ ...
            (.30+beta.*q)./(1+r).^2+(.25+beta.*q)./(1+r).^3);
    end
    function render()
        I=values(1); q=values(2); r=values(3)/100;
        for n=1:4
            labels(n).Text=sprintf('%s: %.4g',names{n},values(n));
        end
        [Q,Inv]=meshgrid(linspace(0,100,31),linspace(1,500,31));
        surf(ax3,Q,Inv,calc(Q,Inv,r),'EdgeColor','none');
        hold(ax3,'on');
        plot3(ax3,q,I,calc(q,I,r),'o','MarkerFaceColor',[.85 .35 .15], ...
            'MarkerEdgeColor','k','MarkerSize',8);
        hold(ax3,'off'); grid(ax3,'on'); view(ax3,40,28);
        xlabel(ax3,'Creative score q'); ylabel(ax3,'Investment I');
        zlabel(ax3,'NPV'); title(ax3,sprintf('Integrated surface | NPV = %.2f',calc(q,I,r)));
        x=linspace(0,100,101);
        plot(axq,x,calc(x,I,r),'LineWidth',2); grid(axq,'on');
        xlabel(axq,'q'); ylabel(axq,'NPV'); title(axq,'Creative score slice');
        x=linspace(1,500,101);
        plot(axi,x,calc(q,x,r),'LineWidth',2); grid(axi,'on');
        xlabel(axi,'I'); ylabel(axi,'NPV'); title(axi,'Investment slice');
        x=linspace(0,.30,101);
        plot(axr,100*x,calc(q,I,x),'LineWidth',2); grid(axr,'on');
        xlabel(axr,'Discount rate (%)'); ylabel(axr,'NPV'); title(axr,'Rate sensitivity');
        drawnow limitrate
    end
end
