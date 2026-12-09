class WeekStrip {
  int weekNum;
  float yPos;
  float avgRating;
  ArrayList<MediaItem> itemsInWeek = new ArrayList<MediaItem>();
  int[] itemsPerDay = new int[7];

  WeekStrip(int weekNum) {
    this.weekNum = weekNum;
    this.yPos = 135 + (weekNum - 1) * 68;
  }

  void addItem(MediaItem item) {
    itemsInWeek.add(item);
  }

  void setPositions() {
    float totalRating = 0;

    for (int i = 0; i < itemsInWeek.size(); i++) {
      MediaItem item = itemsInWeek.get(i);
      totalRating = totalRating + item.rating;

      int dayIndex = getDayNumber(item.day);
      int countToday = itemsPerDay[dayIndex];
      itemsPerDay[dayIndex] = countToday + 1;

      // place items across the week, shifting right if multiple watched in one day
      float startX = 165 + (dayIndex * 112);
      float x = startX + (countToday * 26);
      item.setLocation(x, yPos);
    }

    if (itemsInWeek.size() > 0) {
      avgRating = totalRating / itemsInWeek.size();
    } else {
      avgRating = 0;
    }
  }

  void display() {
    // line thickness shows weekly average rating
    stroke(205, 198, 185);
    float lineThick = map(avgRating, 6, 9, 1, 3);
    strokeWeight(lineThick);
    line(115, yPos, width - 45, yPos);

    // week label on left
    fill(60);
    textAlign(RIGHT, CENTER);
    textSize(12);
    text("Week " + weekNum, 100, yPos - 6);

    fill(130);
    textSize(10);
    text("Avg: " + nf(avgRating, 1, 1), 100, yPos + 8);

    // draw every movie/show in this week
    for (int i = 0; i < itemsInWeek.size(); i++) {
      itemsInWeek.get(i).display();
    }
  }

  MediaItem getHoveredItem() {
    for (int i = 0; i < itemsInWeek.size(); i++) {
      MediaItem item = itemsInWeek.get(i);
      if (item.checkMouse()) {
        return item;
      }
    }
    return null;
  }
}
