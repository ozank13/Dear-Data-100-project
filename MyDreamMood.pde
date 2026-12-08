import java.io.File;

Table dreamData;
boolean dataLoaded = false;

int dateColumn = -1; 
int categoryColumn = -1;
int hoursColumn = -1 ; 

Dream[] dreams;

void setup() {
  size(950, 950);
  pixelDensity(1);


  selectInput("Choose your dream CSV file:", "fileSelected");

}

void fileSelected(File selection) {

  if (selection == null) {
    println("No file selected.");
    return;
    
  }
  
  dreamData = loadTable(selection.getAbsolutePath(), "header");

  if (dreamData == null) {
    println("Could not read CSV file.");
    return;
  }

  String[] headings = dreamData.getColumnTitles();

  for (int i = 0; i < headings.length; i++) {
    if (headings[i].equalsIgnoreCase("Date")) dateColumn = i;
    if (headings[i].equalsIgnoreCase("Category")) categoryColumn = i;
    if (headings[i].equalsIgnoreCase("Hours")) hoursColumn = i;
  }

  if (dateColumn < 0 || categoryColumn < 0 || hoursColumn < 0) {
    println("Check your CSV headings: Date, Category, Hours.");
    return;
  }
  dreams = new Dream[dreamData.getRowCount()];

  for (int i = 0; i < dreamData.getRowCount(); i++) {

    TableRow row = dreamData.getRow(i);

    String date = row.getString(dateColumn);
    String category = row.getString(categoryColumn);
    float hours = row.getFloat(hoursColumn);

    dreams[i] = new Dream(date, category, hours);
  }

  dataLoaded = true;

  println("CSV file loaded successfully!");
  println("Number of dreams: " + dreams.length);

  redraw();
  
}
  

void draw() {

  background(20, 22, 55);


  fill(255);
  textSize(42);
  textAlign(LEFT);
  text("My Dream Mood and Hours of Sleep", 40, 55);

  textSize(16);
  text("Bigger moons mean more hours of sleep", 40, 90);
 
  fill(180, 159, 210);
  ellipse(60, 145, 25, 25);
  fill(255);
  text("Strange", 80, 150);

  fill(245, 195, 70);
  ellipse(190, 145, 25, 25);
  fill(255);
  text("Happy", 210, 150);

  fill(100, 145, 220);
  ellipse(300, 145, 25, 25);
  fill(255);
  text("Scary", 320, 150);

  fill(236, 105, 126);
  ellipse(400, 145, 25, 25);
  fill(255);
  text("Sad", 420, 150);

  fill(100, 180, 130);
  ellipse(490, 145, 25, 25);
  fill(255);
  text("No memory", 510, 150);
  
   if (!dataLoaded) {
    text("Please select your dream CSV file.", 40, 220);
    return;
  }

  for (int i = 0; i < dreams.length; i++) {

    int column = i % 10;
    int rowNumber = i / 10;

    float x = 45 + column * 83;
    float y = 230 + rowNumber * 62;

    dreams[i].display(x, y, i + 1);
    
  }
  
    textAlign(LEFT);
   
    
}


class Dream {

  String date;
  String category;
  float hours;

  Dream(String d, String c, float h) {
    date = d;
    category = c;
    hours = h;
  }


  void display(float x, float y, int number) {

    float moonSize = map(constrain(hours, 5, 8), 5, 8, 25, 52);

    if (category.equalsIgnoreCase("Strange")) {
      fill(180, 159, 210);
    } else if (category.equalsIgnoreCase("Happy")) {
      fill(245, 195, 70);
    } else if (category.equalsIgnoreCase("Scary")) {
      fill(100, 145, 220);
    } else if (category.equalsIgnoreCase("Sad")) {
      fill(236, 105, 126);
    } else if (category.equalsIgnoreCase("No memory")) {
      fill(100, 180, 130);
    } else {
      fill(180);
    }

    noStroke();
    ellipse(x, y, moonSize, moonSize);


    fill(20, 22, 55);
    ellipse(x + moonSize * 0.3, y - 8,
            moonSize * 0.75, moonSize * 0.75);

    fill(255);
    textSize(10);
    textAlign(CENTER);
    text(number, x, y + 30);
  }
}
