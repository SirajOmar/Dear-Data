ArrayList<WeekStrip> weeks = new ArrayList<WeekStrip>();
MediaItem selectedItem = null;
int totalItems = 0;

void setup() {
  size(960, 820);
  smooth();
  loadData();
}

void draw() {
  background(248, 245, 238);
  selectedItem = null;

  drawTitle();
  drawGrid();

  for (int i = 0; i < weeks.size(); i++) {
    WeekStrip w = weeks.get(i);
    w.display();

    MediaItem hovered = w.getHoveredItem();
    if (hovered != null) {
      selectedItem = hovered;
    }
  }

  drawKey();

  if (selectedItem != null) {
    selectedItem.showInfoBox();
  }
}

void loadData() {
  
  for (int w = 1; w <= 9; w++) {
    weeks.add(new WeekStrip(w));
  }

  Table table = loadTable("media_logs.csv", "header");
  totalItems = table.getRowCount();

  for (int i = 0; i < totalItems; i++) {
    TableRow row = table.getRow(i);

    int weekNum = row.getInt("Week");
    String day = row.getString("Day");
    String title = row.getString("Title");
    String type = row.getString("Type");
    String viewing = row.getString("Viewing");
    String genre = row.getString("Genre");
    float rating = row.getFloat("Rating");

    
    if (weekNum >= 1 && weekNum <= 9) {
      MediaItem item = new MediaItem(i + 1, weekNum, day, title, type, viewing, genre, rating);
      WeekStrip currentWeek = weeks.get(weekNum - 1);
      currentWeek.addItem(item);
    }
  }
  for (int i = 0; i < weeks.size(); i++) {
    weeks.get(i).setPositions();
  }
}

int getDayNumber(String dayName) {
  if (dayName.equalsIgnoreCase("Monday")) return 0;
  if (dayName.equalsIgnoreCase("Tuesday")) return 1;
  if (dayName.equalsIgnoreCase("Wednesday")) return 2;
  if (dayName.equalsIgnoreCase("Thursday")) return 3;
  if (dayName.equalsIgnoreCase("Friday")) return 4;
  if (dayName.equalsIgnoreCase("Saturday")) return 5;
  if (dayName.equalsIgnoreCase("Sunday")) return 6;
  return 0;
}

void drawGrid() {
  String[] dayNames = {"MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"};
  fill(80);
  textSize(12);
  textAlign(CENTER, CENTER);

  for (int d = 0; d < 7; d++) {
    float x = 180 + (d * 112);
    text(dayNames[d], x, 95);

    stroke(225, 220, 210);
    strokeWeight(1);
    line(x, 110, x, height - 70);
  }
}

void drawTitle() {
  fill(35);
  textAlign(LEFT, TOP);
  textSize(21);
  text("DEAR DATA 100: 9-Week Film & TV Strip", 35, 22);

  textSize(12.5);
  fill(100);
  text("Showing " + totalItems + " items (Oct 5 - Dec 6) | Hover over any shape for details", 35, 48);
}

void drawKey() {
  fill(50);
  textSize(11.5);
  textAlign(LEFT, BOTTOM);
  text("SHAPES: Circle = Film | Square = TV Episode | Size = Rating (/10) | Thick Border = Cinema", 35, height - 35);
  text("COLOURS: Purple = Fantasy/Mystery | Red = Action/Crime | Dark = Thriller/Horror | Yellow = Comedy | Blue = Drama | Green = Adventure", 35, height - 16);
}
