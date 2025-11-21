#include <Servo.h>

// Pin definitions (matching your original project)
#define TRIG_PIN 10
#define ECHO_PIN 11
#define SERVO_PIN 9

// Global variables
Servo myServo;
long duration;
int distance;

// Servo scanning parameters
const int startAngle = 0;      // Start position
const int endAngle = 180;      // End position  
const int stepDelay = 30;      // Delay between steps (ms)

void setup() {
  Serial.begin(9600);          // Start serial communication
  pinMode(TRIG_PIN, OUTPUT);   // Set TRIG_PIN as output
  pinMode(ECHO_PIN, INPUT);    // Set ECHO_PIN as input
  myServo.attach(SERVO_PIN);   // Attach servo to pin 9

  // Initialize servo to start position
  myServo.write(startAngle);
  delay(500);

  Serial.println("Radar Scanner Started");
}

void loop() {
  // Sweep from start to end angle
  for (int angle = startAngle; angle <= endAngle; angle++) {
    myServo.write(angle);
    delay(stepDelay);

    distance = calculateDistance();

    // Send data in format: angle,distance.
    Serial.print(angle);        // Sends the current degree into the Serial Port
    Serial.print(",");          // Separator
    Serial.print(distance);     // Sends the distance value into the Serial Port
    Serial.print(".");          // Terminator
  }

  // Sweep back from end to start angle
  for (int angle = endAngle; angle >= startAngle; angle--) {
    myServo.write(angle);
    delay(stepDelay);

    distance = calculateDistance();

    // Send data in format: angle,distance.
    Serial.print(angle);
    Serial.print(",");
    Serial.print(distance);
    Serial.print(".");
  }
}

// Function to calculate distance using ultrasonic sensor
int calculateDistance() {
  // Clear the TRIG_PIN
  digitalWrite(TRIG_PIN, LOW);
  delayMicroseconds(2);

  // Send 10µs pulse to TRIG_PIN
  digitalWrite(TRIG_PIN, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG_PIN, LOW);

  // Measure pulse duration on ECHO_PIN
  duration = pulseIn(ECHO_PIN, HIGH);

  // Calculate distance in cm
  distance = (duration * 0.034) / 2;

  return distance;
}
