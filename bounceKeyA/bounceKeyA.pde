float x = 200;
float y = 200;
float Xspeed = 2;
float Yspeed = 4;
boolean moving = false; 

void setup() {
  size(400, 400);
}

void draw() {
  background(255);
  fill(155, 0, 155);
  ellipse(x, y, 50, 50);

  // Bolden bevæger sig kun hvis moving er true
  if (moving) {
    x = x + Xspeed;
    y = y + Yspeed;

    // Bounce når bolden rammer kanterne
    if ((x > width - 25) || (x < 25)) {
      Xspeed = Xspeed * -1;
    }

    if ((y > height - 25) || (y < 25)) {
      Yspeed = Yspeed * -1;
    }
  }
}

void keyPressed() {
  println("Tast trykket:" + key);

  if (key == 'a' || key == 'A') {
    moving = !moving;  // Skift mellem at bevæge sig og stå stille
    println("Bevægelse skiftet til: " + moving);
  }
}
