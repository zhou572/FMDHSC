clear;
clc;

load("k.mat");
x=1:5;
h=plot(x,ksss(:,1), '--+', x,ksss(:,2),'--*',...
    x,ksss(:,3),'--^',x,ksss(:,4), '--x',...
    x,ksss(:,5), '--square',x,ksss(:,6), '--diamond'...
    ,x,ksss(:,7), '--v',x,ksss(:,8), '--o','LineWidth', 1);
grid on; 
ax = gca;
ax.XTick = 1:5;
ax.XTickLabel = {3, 5, 10, 15, 20};
set(gca, 'Box', 'off', 'XLim', [0.8, 5.2],'TickDir', 'out'); 

legend_labels = {'3Sources', '100Leaves', 'COIL20', 'handwritten',...
    'HW2sources', 'MSRC-v5','ORL', 'ORL\_mtv'};  
lgd=legend(h, legend_labels, 'Location', 'south');  
lgd.NumColumns = 2;

xlabel('k', 'FontSize', 15);
ylabel('ACC(%)');

ax1 = axes('Position',get(gca,'Position'),'XAxisLocation','top',...
    'YAxisLocation','right','Color','none','XColor','k','YColor','k'); 
set(ax1,'XTick', [],'YTick', [])


  