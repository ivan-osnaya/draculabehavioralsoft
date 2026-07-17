# Behavioral Analysis Suite GUI v0.2

## New features

- Analysis start time in seconds
- Optional analysis end time
- Experiment metadata
- Camera view selection
- Heatmap bins and color maps
- Manual heatmap minimum and maximum
- Percent occupancy normalization
- Logarithmic heatmap scale
- Webcam detection
- Webcam preview
- Webcam recording
- Metadata CSV and JSON export

## Install

Open Command Prompt inside the extracted folder:

```cmd
py -m pip install -r requirements.txt
py app.py
```

## Build the Windows executable

Double-click:

```text
build_windows_exe.bat
```

The executable will be generated inside:

```text
dist\BehavioralAnalysisSuite\
```

## Current live-mode limitation

v0.2 records video from the selected camera. True real-time tracking and behavioral metrics are planned for v0.3.
