int len = 20;

String generate() {
  String password = "";
  for (int i = 0; i < len; i++) {
    password += (char) round(random(33, 126));
  }
  return password;
}

void setup() {
  String password = generate();
  println(password);
  exit();
}
