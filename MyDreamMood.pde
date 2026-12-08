import java.io.File;

Table dreamData;
boolean dataLoaded = false;

int dateColumn = -1; 
int categoryColumn = -1;
int hoursColumn = -1 ; 

void setup() {
  size(850, 550);
  pixelDensity(1);


  selectInput("Choose your dream CSV file:", "fileSelected");

  background(20, 22, 55);

   fill(255);
  textSize(42);
  textAlign(LEFT);
  text("My Dream", 40, 55);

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
  
  fill(255);
  textSize(16);
  text("What do I dream about when I sleep?", 40, 270);
  
  fill(255);
  textSize(13);
  
fill(245, 195, 70);
noStroke();
ellipse(730, 65, 55, 55);

fill(20, 22, 55);
ellipse(745, 45, 42, 42);

fill(255);

  text("05 Oct - Strange", 40, 310);
  text("06 Oct - No memory", 40, 330);
  text("07 Oct - Sad", 40, 350);
  text("08 Oct - No memory", 40, 370);
  text("09 Oct - No memory", 40, 390);
  
  text("10 Oct - Happy", 220, 310);
  text("11 Oct - Happy", 220, 330);
  text("12 Oct - Scary", 220, 350);
  text("13 Oct - No memory", 220, 370);
  text("14 Oct - Happy", 220, 390);
  

  text("15 Oct - Sad", 400, 310);
  text("16 Oct - No memory", 400, 330);
  text("17 Oct - No memory", 400, 350);
  text("18 Oct - Strange", 400, 370);
  text("19 Oct - Happy", 400, 390);


  text("20 Oct - No memory", 570, 310);
  text("21 Oct - Strange", 570, 330);
  text("22 Oct - Scary", 570, 350);
  text("23 Oct - Happy", 570, 370);
  text("24 Oct - No memory", 570, 390);


  fill(255);
  textSize(13);

  if (dataLoaded) {
    text("CSV loaded successfully! Dreams: " +
      dreamData.getRowCount(), 40, 460);
  } else {
    text("Select a CSV file to load your dream data.", 40, 460);
  }
}

void fileSelected(File selection) {


  if (selection == null) {
    println("No file selected.");
    return;
  }

  dreamData = loadTable(selection.getAbsolutePath(), "header");


  if (dreamData != null) {

    dataLoaded = true;

    println("CSV file loaded successfully!");

 
    println("Number of dreams: " + dreamData.getRowCount());

  } else {

    println("Could not load the CSV file.");

  }

} 
void draw() {
}
