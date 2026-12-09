class MediaItem {
  int id;
  int week;
  float x, y;
  float rating;
  float shapeSize;
  String day, title, type, viewing, genre;
  color c;

  MediaItem(int id, int week, String day, String title, String type, String viewing, String genre, float rating) {
    this.id = id;
    this.week = week;
    this.day = day;
    this.title = title;
    this.type = type;
    this.viewing = viewing;
    this.genre = genre;
    this.rating = rating;

    // scale size based on rating out of 10
    this.shapeSize = map(rating, 5, 10, 14, 30);
    this.c = pickColor(genre);
  }

  void setLocation(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void display() {
    // draw ring around shape when mouse hovers over it
    if (checkMouse()) {
      noFill();
      stroke(30);
      strokeWeight(2);
      ellipse(x, y, shapeSize + 10, shapeSize + 10);
    }

    // thicker outline if watched at the cinema
    stroke(40, 38, 35, 210);
    if (viewing.equalsIgnoreCase("Cinema")) {
      strokeWeight(3.2);
    } else {
      strokeWeight(1.2);
    }

    fill(c, 200);

    // circle for movies, rounded square for TV episodes
    if (type.equalsIgnoreCase("Film")) {
      ellipse(x, y, shapeSize, shapeSize);
      noFill();
      ellipse(x, y, shapeSize * 0.45, shapeSize * 0.45);
    } else {
      rectMode(CENTER);
      rect(x, y, shapeSize * 0.85, shapeSize * 0.7, 4);
    }
  }

  boolean checkMouse() {
    float d = dist(mouseX, mouseY, x, y);
    if (d < shapeSize * 0.6) {
      return true;
    } else {
      return false;
    }
  }

  void showInfoBox() {
    float boxW = 300;
    float boxH = 92;
    float bx = mouseX + 15;
    float by = mouseY - 45;

    // keep info box from going off the right or top edge
    if (bx + boxW > width - 20) {
      bx = mouseX - boxW - 15;
    }
    if (by < 20) {
      by = 20;
    }

    fill(35, 33, 30, 235);
    noStroke();
    rectMode(CORNER);
    rect(bx, by, boxW, boxH, 8);

    fill(255);
    textAlign(LEFT, TOP);
    textSize(13);
    text("#" + id + ": " + title, bx + 12, by + 10);

    fill(210);
    textSize(11);
    text("Week " + week + " (" + day + ") | " + type, bx + 12, by + 32);
    text("Genre: " + genre, bx + 12, by + 50);
    text("Rating: " + rating + "/10 | " + viewing, bx + 12, by + 68);
  }

  color pickColor(String g) {
    g = g.toLowerCase();
    if (g.contains("fantasy") || g.contains("mystery")) {
      return color(142, 108, 179); // purple
    }
    if (g.contains("action") || g.contains("crime") || g.contains("superhero")) {
      return color(225, 85, 84);   // red
    }
    if (g.contains("thriller") || g.contains("horror")) {
      return color(65, 65, 70);    // dark grey
    }
    if (g.contains("comedy") || g.contains("romance")) {
      return color(245, 195, 66);  // yellow
    }
    if (g.contains("drama")) {
      return color(78, 137, 174);  // blue
    }
    return color(106, 168, 134);   // green
  }
}
