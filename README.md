# MATLAB LiDAR SLAM Pipeline

🏆 **Top Performer, MATLAB SLAM Challenge**, Aeromodelling Club, IIT Guwahati ([announcement](https://www.instagram.com/p/DcqR_CNmO1q/))

![MATLAB](https://img.shields.io/badge/MATLAB-R2024a-orange?style=for-the-badge&logo=mathworks)
![Navigation Toolbox](https://img.shields.io/badge/Navigation-Toolbox-blue?style=for-the-badge)
![LiDAR](https://img.shields.io/badge/LiDAR-SLAM-success?style=for-the-badge)
![Autonomous Robotics](https://img.shields.io/badge/Autonomous-Robotics-purple?style=for-the-badge)
![Localization](https://img.shields.io/badge/Robot-Localization-brightgreen?style=for-the-badge)


Implementation of a complete **2D LiDAR-based Simultaneous Localization and Mapping (SLAM)** pipeline in **MATLAB** using the Navigation Toolbox.

The project estimates robot motion from sequential LiDAR scans, performs scan registration, detects loop closures, optimizes the pose graph, and generates a globally consistent occupancy map.

---

## Project Overview

This project demonstrates the complete SLAM workflow used in autonomous robotic systems.

The pipeline includes:

- Sequential LiDAR scan processing
- Scan matching
- Robot pose estimation
- Pose graph construction
- Loop closure detection
- Pose graph optimization
- Occupancy map generation

The implementation utilizes MATLAB's built-in SLAM framework while focusing on understanding the complete robotics workflow from raw sensor data to map generation.

---

## Features

- 71 sequential LiDAR scans processed
- Automatic scan registration
- Pose graph construction
- Loop closure optimization
- Drift correction
- Occupancy grid map generation
- Robot trajectory visualization
- Parameter tuning for loop closure detection

---

## Algorithms Used

- LiDAR Scan Processing
- Scan Matching
- Pose Graph SLAM
- Loop Closure Detection
- Graph Optimization
- Occupancy Grid Mapping

---

## Technologies

- MATLAB
- Navigation Toolbox
- lidarScan
- lidarSLAM
- buildMap()

---

## Dataset

The provided dataset contains

- 71 sequential LiDAR scans
- MATLAB `lidarScan` objects
- Maximum sensor range ≈ 10 m

---

## Repository Structure

```
MATLAB-LiDAR-SLAM
│
├──LICENSE
├── README.md
├── report
│   └── MATLAB_SLAM_Report.pdf
├── src
│   └── SLAM.m
├── data
|    └── SlamData.mat
└── results
    ├── sample_scan.png
    ├── occupancy_compare.png
    ├── pose_graph_compare.png
    ├── threshold_compare.png
    └── trajectory_compare.png

```

---

##  How to Run

### Prerequisites

- MATLAB R2024a (or later)
- Navigation Toolbox

### Installation

Clone the repository:

```bash
git clone https://github.com/krishna-balaji-1/MATLAB-LiDAR-SLAM.git
cd MATLAB-LiDAR-SLAM
```

Open the repository in MATLAB and navigate to the `src` directory.

Run the script:

```matlab
run('SLAM.m')
```

The script will:

- Load the LiDAR dataset
- Visualize LiDAR scan
- Construct the SLAM pose graph
- Detect and optimize loop closures
- Optimize the trajectory
- Generate the final occupancy map
- Print SLAM statistics

---

## Final Configuration

| Parameter | Value |
|-----------|------:|
| Map Resolution | **20 cells/m** |
| Maximum LiDAR Range | **10 m** |
| Loop Closure Threshold | **210** |
| Loop Closure Search Radius | **8 m** |
| Total Scans | **71** |

---

## Results

### Pose Graph Statistics

| Metric | Value |
|---------|------:|
| Scans Processed | 71 |
| Graph Nodes | 71 |
| Graph Edges | 82 |
| Loop Closures | 12 |

---

### Loop Closure Threshold Comparison

| Threshold | Loop Closures |
|-----------:|--------------:|
|150|31|
|180|19|
|210|12|
|240|10|
|270|10|

---

### Drift Analysis

Although varying the loop closure threshold changed the number of detected loop closures (31 to 10), the resulting trajectories and occupancy maps remained visually consistent.

This demonstrates that the dataset possessed strong geometric consistency and that MATLAB's native scan registration provided reliable pose estimation with minimal accumulated drift across all 71 LiDAR scans.

---

## Example Results

### Sample LiDAR Scan<br>

<img width="410" height="400" alt="image" src="https://github.com/user-attachments/assets/be779a96-19e2-434b-9e5e-33aa6fb0f636" /><br>

### Pose Graph

<img width="1689" height="964" alt="pose graph compare" src="https://github.com/user-attachments/assets/d2e9c46c-d2d8-4da9-af20-d355f487db06" /><br>

### Robot Trajectory

<img width="1462" height="850" alt="trajectory compare" src="https://github.com/user-attachments/assets/8cf5132b-9797-4910-b747-a2ff52b49ac3" /><br>

| Occupancy Map | Final Optimized SLAM |
|:-----------------------:|:--------------------:|
| <img width="468" height="400" alt="unoptimized occupancy" src="https://github.com/user-attachments/assets/d5e4504f-b08d-4966-9c56-219274635e1b" > | <img width="468" height="400" alt="final occupancy" src="https://github.com/user-attachments/assets/885c16eb-1431-44a0-90a1-dfd0a651cba3" > |


---

##  Report

A detailed technical report documenting the SLAM pipeline, implementation methodology, parameter tuning, experimental results, and analysis is available in the `report/` directory.

---

## Future Improvements

- Implement ICP-based scan registration
- Extend the pipeline to 3D LiDAR SLAM
- Real-time SLAM
- Custom scan matching algorithms
- ROS integration
- Multi-sensor fusion with IMU

---
