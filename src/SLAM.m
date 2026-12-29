%load('../data/SlamData.mat');    
count = numel(scans);


% LiDAR Scan Visualization
figure;
plot(scans{1});
title('Sample LiDAR Scan');


mapResolution = 20;    
maxRange = 10;      %calculated from data


% Unoptimized SLAM
slamNoLC = lidarSLAM(mapResolution,maxRange);

slamNoLC.LoopClosureThreshold = 1e10;
for k = 1:count
    addScan(slamNoLC,scans{k});
end

[scansNoLC, posesNoLC] = scansAndPoses(slamNoLC);

mapNoLC = buildMap(scansNoLC,posesNoLC,mapResolution,maxRange);


% Optimized SLAM
slamLC = lidarSLAM(mapResolution,maxRange);

slamLC.LoopClosureThreshold = 210;
slamLC.LoopClosureSearchRadius = 8;

for k = 1:count
    addScan(slamLC,scans{k});
end

[scansLC, posesLC] = scansAndPoses(slamLC);

mapLC = buildMap(scansLC,posesLC,mapResolution,maxRange);


% Pose Graph
figure;

subplot(1,2,1)
show(slamNoLC);
title('Pose Graph Without Loop Closure')

subplot(1,2,2)
show(slamLC);
title('Pose Graph After Optimization')

sgtitle('Effect of Loop Closure on Pose Graph')


% Trajectory
figure;

subplot(1,2,1)
plot(posesNoLC(:,1),posesNoLC(:,2),'LineWidth',2)
axis equal
grid on
title('Trajectory Without Loop Closure')
xlabel('X (m)')
ylabel('Y (m)')

subplot(1,2,2)
plot(posesLC(:,1),posesLC(:,2),'LineWidth',2)
axis equal
grid on
title('Trajectory After Optimization')
xlabel('X (m)')
ylabel('Y (m)')

sgtitle('Drift Reduction Through Loop Closure')


% Occupancy Map
figure;
subplot(1,2,1)
show(mapNoLC)
title('Occupancy Map Without Loop Closure')
subplot(1,2,2)
show(mapLC)
title('Optimized Occupancy Map')


% Final SLAM
figure;
show(mapLC)
title('Final Corrected SLAM Result')


% Loop closure Stats
pg = slamLC.PoseGraph;

fprintf('Stats\n');
fprintf('Input Scans           : %d\n', count);
fprintf('Pose Graph Nodes      : %d\n', pg.NumNodes);
fprintf('Pose Graph Edges      : %d\n', pg.NumEdges);
fprintf('Loop Closure Edges    : %d\n', pg.NumLoopClosureEdges);
