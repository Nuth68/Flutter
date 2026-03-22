abstract class Shape {
  double area();
  String describe();
}

class Circle extends Shape {
  final double r;
  Circle(this.r);

  @override
  double area() => 3.1416 * r * r;

  @override
  String describe() => "Circle (r=$r)";
}

class Rectangle extends Shape {
  final double w, h;
  Rectangle(this.w, this.h);

  @override
  double area() => w * h;

  @override
  String describe() => "Rectangle (${w}x$h)";
}

class Triangle extends Shape {
  final double b, h;
  Triangle(this.b, this.h);

  @override
  double area() => 0.5 * b * h;

  @override
  String describe() => "Triangle (b=$b, h=$h)";
}