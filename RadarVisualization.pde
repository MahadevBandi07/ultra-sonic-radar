import processing.serial.*;
import java.awt.event.KeyEvent;
import java.io.IOException;

Serial myPort;
String angle = "";
String distance = "";
String data = "";
String noObject;
float pixsDistance;
int iAngle, iDistance;
int index1 = 0;
int lastAngle = -1;

int[] prevDistances = new int[181];
boolean[] hasData = new boolean[181];

void setup() {
  size(1200, 700);
  smooth();
  // Change the port name (e.g., "COM7" on Windows or "/dev/ttyUSB0" on Linux/Mac)
  myPort = new Serial(this, "COM7", 9600);
  myPort.bufferUntil('.');
  for (int i = 0; i < 181; i++) {
    prevDistances[i] = 0;
    hasData[i] = false;
  }
}

void draw() {
  fill(0);
  noStroke();
  rect(0, 0, width, height - height * 0.065);
  fill(98, 245, 31);
  drawRadar();
  drawPreviousSweep();
  drawLine();
  drawObject();
  drawText();
}

void serialEvent(Serial myPort) {
  data = myPort.readStringUntil('.');
  if (data != null) {
    data = data.substring(0, data.length() - 1);
    int index1 = data.indexOf(",");
    if (index1 > 0) {
      angle = data.substring(0, index1);
      distance = data.substring(index1 + 1);
      iAngle = int(angle);
      iDistance = int(distance);
      if (lastAngle > 170 && iAngle < 10) {
        for (int i = 0; i < 181; i++) hasData[i] = false;
      }
      if (iAngle >= 0 && iAngle <= 180) {
        prevDistances[iAngle] = iDistance;
        hasData[iAngle] = true;
      }
      lastAngle = iAngle;
    }
  }
}

void drawRadar() {
  pushMatrix();
  translate(width / 2, height - height * 0.074);
  noFill();
  strokeWeight(2);
  stroke(98, 245, 31);
  for (float f : new float[]{0.0625, 0.27, 0.479, 0.687})
    arc(0, 0, (width - width * f), (width - width * f), PI, TWO_PI);
  for (int ang = 0; ang <= 180; ang += 30)
    line(0, 0, (-width / 2) * cos(radians(ang)), (-width / 2) * sin(radians(ang)));
  popMatrix();
}

void drawPreviousSweep() {
  pushMatrix();
  translate(width / 2, height - height * 0.074);
  stroke(100, 0, 0, 100);
  strokeWeight(7);
  for (int i = 0; i <= 180; i++) {
    if (hasData[i] && prevDistances[i] < 40) {
      float px = prevDistances[i] * ((height - height * 0.1666) * 0.025);
      line(px * cos(radians(i)), -px * sin(radians(i)),
           (width - width * 0.505) * cos(radians(i)), -(width - width * 0.505) * sin(radians(i)));
    }
  }
  popMatrix();
}

void drawObject() {
  pushMatrix();
  translate(width / 2, height - height * 0.074);
  strokeWeight(9);
  stroke(255, 10, 10);
  pixsDistance = iDistance * ((height - height * 0.1666) * 0.025);
  if (iDistance < 40) {
    line(pixsDistance * cos(radians(iAngle)), -pixsDistance * sin(radians(iAngle)),
         (width - width * 0.505) * cos(radians(iAngle)), -(width - width * 0.505) * sin(radians(iAngle)));
  }
  popMatrix();
}

void drawLine() {
  pushMatrix();
  strokeWeight(9);
  stroke(30, 250, 60);
  translate(width / 2, height - height * 0.074);
  line(0, 0, (height - height * 0.12) * cos(radians(iAngle)), -(height - height * 0.12) * sin(radians(iAngle)));
  popMatrix();
}

void drawText() {
  pushMatrix();
  noObject = iDistance > 40 ? "Out of Range" : "In Range";
  fill(0);
  noStroke();
  rect(0, height - height * 0.0648, width, height);
  fill(98, 245, 31);
  textSize(25);
  text("10cm", width - width * 0.3854, height - height * 0.0833);
  text("20cm", width - width * 0.281, height - height * 0.0833);
  text("30cm", width - width * 0.177, height - height * 0.0833);
  text("40cm", width - width * 0.0729, height - height * 0.0833);
  textSize(40);
  text("Angle: " + iAngle + "°", width - width * 0.55, height - height * 0.0277);
  text("Distance: " + (iDistance < 40 ? iDistance + " cm" : noObject),
       width - width * 0.3, height - height * 0.0277);
  popMatrix();
}
