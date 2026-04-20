// CHILD CLASS - Triangle
public class Triangle extends Shape {
    
    // PROPERTIES specific to Triangle
    private Decimal base;
    private Decimal height;
    private Decimal side1;
    private Decimal side2;
    private Decimal side3;
    
    // CONSTRUCTOR
    public Triangle(Decimal base, Decimal height, Decimal side1, Decimal side2, Decimal side3) {
        // Call parent constructor
        super('Triangle');
        
        // Set triangle-specific properties
        this.base = base;
        this.height = height;
        this.side1 = side1;
        this.side2 = side2;
        this.side3 = side3;
    }
    
    // OVERRIDE calculateArea method
    // Triangle area formula: (base * height) / 2
    public override Decimal calculateArea() {
        Decimal area = (this.base * this.height) / 2;
        
        return area;
    }
    
    // OVERRIDE calculatePerimeter method
    // Triangle perimeter formula: sum of all three sides
    public override Decimal calculatePerimeter() {
        Decimal perimeter = this.side1 + this.side2 + this.side3;
        
        return perimeter;
    }
    
    // OVERRIDE displayInfo method
    public override void displayInfo() {
        super.displayInfo();
        
        System.debug('Base: ' + this.base);
        System.debug('Height: ' + this.height);
        System.debug('Sides: ' + this.side1 + ', ' + this.side2 + ', ' + this.side3);
        System.debug('Area: ' + this.calculateArea());
        System.debug('Perimeter: ' + this.calculatePerimeter());
    }
}
