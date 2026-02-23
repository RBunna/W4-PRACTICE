enum Test {
  a("1"),
  b("2"),
  c("3");

  final String color;

  const Test(this.color);
}

void main() {
  Map<Test, num> test = {Test.a: 1};

  print(test);

  test.addAll({Test.a: 2, Test.b: 1});
  print(test);

  print(test.containsKey(Test.a));
  print(test.containsKey(Test.c));

  test.update(Test.a, (value) => value += 2);
  print(test);
}
