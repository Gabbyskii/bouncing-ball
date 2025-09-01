float x = 200;
float y = 200;
//boolean moveRight = true;

float Xspeed = 2;
float Yspeed = 4;

void setup () {
size(400,400);

}

void draw () {
 background(255);
 fill(155,0,155);
 ellipse(x,y,50,50);
 
 x = x + Xspeed;
 y = y + Yspeed;
 
 
 if ((x > width ) || (x < 0 )) {
  Xspeed = Xspeed * -1;
 }
 
 if ((y > height) || ( y < 0 )) {
  Yspeed = Yspeed * -1;
 }
}
