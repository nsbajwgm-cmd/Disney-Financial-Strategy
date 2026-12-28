% Run in MATLAB R2026a or later. Change these assumptions as needed.
I = 100; q = 60; r = 0.10;
f = @(score, investment) -investment + investment .* ( ...
    (0.28 + 0.003 .* score) ./ (1+r) + ...
    (0.30 + 0.003 .* score) ./ (1+r).^2 + ...
    (0.25 + 0.003 .* score) ./ (1+r).^3);
[Q, Inv] = meshgrid(linspace(0,100,41), linspace(50,200,41));
fig = figure('Name','Disney financial surface','Color','w', ...
    'Position',[100 100 900 650]);
ax = axes(fig);
surf(ax,Q,Inv,f(Q,Inv),'EdgeColor','none');
hold(ax,'on');
plot3(ax,q,I,f(q,I),'o','MarkerSize',9,'MarkerFaceColor',[.85 .25 .12], ...
    'MarkerEdgeColor','k');
xlabel(ax,'Creative score'); ylabel(ax,'Investment'); zlabel(ax,'NPV');
title(ax,sprintf('Creative capital surface (r = %.1f%%)',100*r));
colorbar(ax); grid(ax,'on'); view(ax,40,28);
drawnow;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end
outfile = fullfile(outdir,'disney_matlab_surface.html');
exportgraphics(fig,outfile);
fprintf('HTML saved: %s\n',outfile);
fprintf('File exists: %d\n',isfile(outfile));
