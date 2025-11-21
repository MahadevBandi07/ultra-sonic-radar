# Ultrasonic Radar

A simple ultrasonic radar project using an HC-SR04 ultrasonic sensor and a servo motor (Arduino) with a Processing visualization.

## Files
- `arduino/UltrasonicRadar.ino` - Arduino sketch (upload via Arduino IDE)
- `processing/RadarVisualization.pde` - Processing visualization (open in Processing IDE)
- `README.md` - this file
- `LICENSE` - MIT License
- `.gitignore` - suggested ignores

## Team
- Mahadev Bandi
- Vidushi
- Aashi Goel
- Niyati
- Anurag

## Quick start
1. Connect HC-SR04 TRIG to pin 10, ECHO to pin 11, and servo signal to pin 9 on the Arduino.
2. Upload `arduino/UltrasonicRadar.ino` to the Arduino.
3. Open Processing, set the serial port (e.g., "COM7" or "/dev/ttyUSB0") in `processing/RadarVisualization.pde`, and run.

## Notes
- Adjust `stepDelay` in the Arduino sketch to change scanning speed.
- The Processing sketch expects data in the format: `angle,distance.` ending with a dot.
