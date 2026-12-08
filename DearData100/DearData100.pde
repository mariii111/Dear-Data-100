PImage worldMap;
Table table;

final int BASE = 960;

String[] names = {
  "Pakistani", "Somali", "Afghan", "Bengali", "Kurdish", "Moldova",
  "Moroccan", "Algerian", "Eritrean", "Ugandan", "Ghanaian", "Jamaican",
  "Sierra Leonean", "Congolese", "Yemeni", "Albanian", "Japanese", "Colombian",
  "Turkish", "Syrian", "Nigerian", "Filipino", "Indian", "Chinese", "Vietnamese",
  "Sri Lankan", "British", "Iranian", "Egyptian", "Iraqi"
};

float[] lats = {
  30, 5, 33.9, 23.7, 36.5, 47,
  31.8, 28, 15.2, 1.4, 7.9, 18.1,
  8.5, -2.9, 15.5, 41.1, 36.2, 4.6,
  39, 35, 9.1, 12.9, 22, 35, 14.1,
  7.9, 54, 32.4, 26.8, 33
};

float[] lons = {
  70, 46, 67.7, 90.4, 43.5, 28.4,
  -7, 2.6, 39.8, 32.3, -1, -77.3,
  -11.8, 23.7, 48, 20.2, 138.3, -74.3,
  35, 38.5, 8.7, 121.8, 79, 103, 108.3,
  80.7, -2, 53.7, 30.8, 43.7
};

String[] groups = {
  "Law", "Psychology", "Engineering", "Politics & IR", "Sociology & Criminology",
  "Computing, Data & Maths", "Economics & Finance", "Business & Marketing",
  "Health", "Media & Journalism"
};

color[] groupColors = new color[10];

void setup() {
  size(700, 700);
  rectMode(CENTER);
  noLoop();

  worldMap = loadImage("WorldMap.jpg");
  table = loadTable("deardata.csv", "header");

  groupColors[0] = color(147, 0, 0);
  groupColors[1] = color(57, 101, 193);
  groupColors[2] = color(156, 63, 183);
  groupColors[3] = color(88, 165, 107);
  groupColors[4] = color(206, 135, 48);
  groupColors[5] = color(209, 15, 177);
  groupColors[6] = color(5, 5, 5);
  groupColors[7] = color(131, 76, 3);
  groupColors[8] = color(21, 100, 26);
  groupColors[9] = color(0, 170, 190);
}

void draw() {
  scale(width / (float) BASE);
  image(worldMap, 0, 0, BASE, BASE);

  int[] seen = new int[names.length];

  for (TableRow row : table.rows()) {
    String eth = row.getString("Ethnicity");
    int place = findCountry(eth);
    if (place == -1) {
      println("Country not in list: " + eth);
      continue;
    }

    // spiral outward so students from the same country don't overlap
    int count = seen[place]++;
    float r = 12 * sqrt(count);
    float x = mapX(lons[place]) + cos(count * 2.4) * r;
    float y = mapY(lats[place]) + sin(count * 2.4) * r;

    // line thickness: year 1 = 1, year 2 = 3.5, year 3 = 6
    float thickness = 1 + (row.getInt("Year of Study") - 1) * 2.5;
    drawStudent(x, y, row.getString("Gender"),
                courseColor(row.getString("Course")), thickness);
  }

  drawLegend();
}

// finds a country in the names list: returns its position, or -1 if missing
int findCountry(String ethnicity) {
  if (ethnicity == null) return -1;
  for (int i = 0; i < names.length; i++) {
    if (names[i].equalsIgnoreCase(ethnicity.trim())) {
      return i;
    }
  }
  return -1;
}

// turns a longitude into an x pixel (the map image is 1921 pixels wide,
// and we scale it down to fit our 960 pixel window)
float mapX(float lon) {
  return (66 + (lon + 168) * 5.0) * BASE / 1921;
}

// turns a latitude into a y pixel, interpolating between measured points
float mapY(float lat) {
  float[] knownLat = {-53, -34.8, -23, 0, 30, 41, 51.5, 71, 83.6};
  float[] knownY = {1389, 1270, 1213, 1102, 934, 865, 802, 655, 513};

  for (int i = 0; i < knownLat.length - 1; i++) {
    if (lat <= knownLat[i + 1]) {
      float y = map(lat, knownLat[i], knownLat[i + 1], knownY[i], knownY[i + 1]);
      return y * BASE / 1921;
    }
  }
  return knownY[knownY.length - 1] * BASE / 1921;
}

// finds which group a course belongs to and returns that group's colour
color courseColor(String course) {
  if (course == null) return groupColors[9];
  String c = course.toLowerCase();

  if (c.contains("law")) return groupColors[0];
  if (c.contains("psychology")) return groupColors[1];
  if (c.contains("engineering")) return groupColors[2];
  if (c.contains("politic")) return groupColors[3];
  if (c.contains("sociology") || c.contains("crim")) return groupColors[4];
  if (c.contains("computer") || c.contains("data science") || c.contains("maths")) return groupColors[5];
  if (c.contains("econ") || c.contains("financ") || c.contains("accounting") || c.contains("actuarial")) return groupColors[6];
  if (c.contains("business") || c.contains("marketing")) return groupColors[7];
  if (c.contains("midwifery") || c.contains("speech")) return groupColors[8];
  return groupColors[9];   // journalism and media
}

// draws one student: a circle for Female, a square for Male
void drawStudent(float x, float y, String gender, color c, float thickness) {
  stroke(c);
  strokeWeight(thickness);
  fill(c, 70);

  if ("Female".equals(gender)) {
    ellipse(x, y, 14, 14);
  } else {
    rect(x, y, 14, 14);
  }
}

void label(String words, float x, float y) {
  fill(255);
  noStroke();
  text(words, x, y);
}

void drawLegend() {
  textAlign(LEFT, CENTER);
  textSize(13);

  noStroke();
  fill(0, 150);
  rect(BASE / 2, 840, 940, 230);

  // gender
  label("Gender", 30, 745);
  drawStudent(40, 773, "Female", color(200), 1.5);
  label("Female", 56, 773);
  drawStudent(40, 797, "Male", color(200), 1.5);
  label("Male", 56, 797);

  // year of study
  label("Year of study (line thickness)", 30, 837);
  for (int year = 1; year <= 3; year++) {
    float y = 863 + (year - 1) * 24;
    drawStudent(40, y, "Female", color(200), 1 + (year - 1) * 2.5);
    label("Year " + year, 62, y);
  }

  // course colours: 5 per column
  label("Course (colour)", 330, 745);
  for (int i = 0; i < groups.length; i++) {
    float x = 340 + (i / 5) * 300;
    float y = 773 + (i % 5) * 24;
    noStroke();
    fill(groupColors[i]);
    rect(x, y, 14, 14);
    label(groups[i], x + 14, y);
  }
}
