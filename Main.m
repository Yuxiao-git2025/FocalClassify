% Focal mechanism classification in the Kaverina spherical triangle
% This main script compares two classification schemes:
%   1. Wan (2024): relative areal strain As of the horizontal strain rosette
%   2. Zoback (1992): P, T and B axis plunge table
%   3. Amelung and King (1997): strain rosette
%
% The beachball and As values use the same SDR convention as MEC_SDR2TPB:
% strike clockwise from north, dip from horizontal, rake of the hanging wall
% For Wan et al: names={'NF','NS','SS','TS','TF'};
% For Zoback et al: names={'NF','NS','SS','TS','TF','U'};
close all; clc;
PATH=pwd;
outDir=fullfile(PATH,'Output');
plotDir=fullfile(PATH,'plot');

% 1. Random mechanisms
rng(2026);
nRand=200;
randSDR=[360*rand(nRand,1),90*rand(nRand,1),-180+360*rand(nRand,1)];
randRes=Classify(randSDR);
% CSV output
Trand=table(randSDR(:,1),randSDR(:,2),randSDR(:,3), ...
    randRes.plP,randRes.plT,randRes.plB,randRes.As, ...
    randRes.nameW,randRes.nameZ, ...
    'VariableNames',{'Strike','Dip','Rake','PlungeP','PlungeT','PlungeB', ...
    'As','ClassWan','ClassZoback'});
writetable(Trand,fullfile(outDir,'RandomMechanisms.csv'));

% 2. Sliding Angle Scanning Test
rakeSweep=(-180:10:180)';
sweepSDR=[30*ones(numel(rakeSweep),1),45*ones(numel(rakeSweep),1),rakeSweep]; % e.g., 30/45/Rake
sweepRes=Classify(sweepSDR);
Tsweep=table(sweepSDR(:,1),sweepSDR(:,2),sweepSDR(:,3), ...
    sweepRes.plP,sweepRes.plT,sweepRes.plB,sweepRes.As, ...
    sweepRes.nameW,sweepRes.nameZ, ...
    'VariableNames',{'Strike','Dip','Rake','PlungeP','PlungeT','PlungeB', ...
    'As','ClassWan','ClassZoback'});
writetable(Tsweep,fullfile(outDir,'SweepMechanims.csv'));

% 3. Set mechanisms spread over the triangle for comparison
ns=40;
[showSDR,showRes]=SelectSDR(ns);
Tshow=table(showSDR(:,1),showSDR(:,2),showSDR(:,3), ...
    showRes.plP,showRes.plT,showRes.plB,showRes.As, ...
    showRes.nameW,showRes.nameZ, ...
    'VariableNames',{'Strike','Dip','Rake','PlungeP','PlungeT','PlungeB', ...
    'As','ClassWan','ClassZoback'});
writetable(Tshow,fullfile(outDir,'SelectedMechanisms.csv'));

%% Figure 1: As classification
fig1=figure('Color','w','Position',[80 40 780 860]);
ax1=axes(fig1);
MEC_PlotAsTriangle(ax1,true);

%% Figure 2: Zoback classification
fig2=figure('Color','w','Position',[80 40 820 900]);
ax2=axes(fig2);
MEC_PlotZobackTriangle(ax2,true);

%% Figure 3: Beachballs on the two classification backgrounds
fig3=figure('Color','w','Position',[30 30 1360 840]);
tl=tiledlayout(fig3,1,2,'TileSpacing','compact','Padding','compact');

ax=nexttile(tl);
MEC_PlotAsTriangle(ax,true,false);
hold(ax,'on');
for i=1:ns
    MEC_PlotBeachballAt(showSDR(i,:),showRes.x(i),showRes.y(i),0.047,[0 0 0],ax);
end

ax=nexttile(tl);
MEC_PlotZobackTriangle(ax,true,false);
hold(ax,'on');
for i=1:ns
    MEC_PlotBeachballAt(showSDR(i,:),showRes.x(i),showRes.y(i),0.047,[0 0 0],ax);
end


%% Figure 4: Horizontal strain rosettes
fig4=figure('Color','w','Position',[100 100 1200 430]);
tl4=tiledlayout(fig4,1,3,'TileSpacing','compact','Padding','compact');
demoSDR=[30 45 -90;90 90 0;135 45 90];
for i=1:3
    ax=nexttile(tl4);
    MEC_PlotStrainRosette(demoSDR(i,1),demoSDR(i,2),demoSDR(i,3),ax);
end




% exportgraphics(fig1,fullfile(plotDir,'Fig1_AsTriangle.png'),'Resolution',300);
% exportgraphics(fig2,fullfile(plotDir,'Fig2_ZobackTriangle.png'),'Resolution',300);
% exportgraphics(fig3,fullfile(plotDir,'Fig3_Compare.png'),'Resolution',300);
% exportgraphics(fig4,fullfile(plotDir,'Fig4_StrainRosette.png'),'Resolution',300);

function S=Classify(sdr)
[t,p,b]=MEC_SDR2TPB(sdr(:,1),sdr(:,2),sdr(:,3));
S.plP=abs(p(:,2));
S.plT=abs(t(:,2));
S.plB=abs(b(:,2));
S.As=MEC_SDR2As(sdr(:,1),sdr(:,2),sdr(:,3));
[S.clsW,S.nameW]=MEC_ClassifyAs(S.As);
[S.clsZ,S.nameZ]=MEC_ClassifyZoback(S.plP,S.plT,S.plB);
[S.x,S.y]=MEC_KaverinaProject(S.plP,S.plT,S.plB);
end

function [selSDR,selRes]=SelectSDR(nSel)
% Select well-separated mechanisms from a random pool. Farthest-point
% sampling is used so that the 25 beachballs do not pile up in one region.
nPool=1500;
poolSDR=[360*rand(nPool,1),90*rand(nPool,1),-180+360*rand(nPool,1)];
poolRes=Classify(poolSDR);
keep=abs(poolRes.x)<0.52&poolRes.y>-0.36&poolRes.y<0.76;
poolSDR=poolSDR(keep,:);
poolRes=Classify(poolSDR);
np=size(poolSDR,1);
if np<nSel
    error('localSelectSDR:tooFew','Not enough candidate mechanisms for selection.');
end
idx=zeros(nSel,1);
dist=inf(np,1);
for k=1:nSel
    [~,i]=max(dist);
    idx(k)=i;
    dist=min(dist,hypot(poolRes.x-poolRes.x(i),poolRes.y-poolRes.y(i)));
end
selSDR=poolSDR(idx,:);
selRes=Classify(selSDR);
end
