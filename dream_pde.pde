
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

    float moonSize = map(constrain(hours, 2, 8), 5, 8, 25, 52);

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
