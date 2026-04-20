// CHILD CLASS - Circle
public class Circle extends Shape {
    
    // PROPERTY specific to Circle
    private Decimal radius;
    
    // CONSTRUCTOR
    public Circle(Decimal radius) {
        // Call parent constructor with shape name
        super('Circle');
        
        // Set circle-specific property
        this.radius = radius;
    }
    
    // OVERRIDE calculateArea method
    // Circle area formula: π * r²
    public override Decimal calculateArea() {
        // Math.PI is a constant (approximately 3.14159)
        // Math.pow(radius, 2) calculates radius squared
        Decimal area = Math.PI * radius * radius;
        
        return area;
    }
    
    // OVERRIDE calculatePerimeter method
    // Circle perimeter (circumference) formula: 2 * π * r
    public override Decimal calculatePerimeter() {
        Decimal perimeter = 2 * Math.PI * this.radius;
        
        return perimeter;
    }
    
    // OVERRIDE displayInfo method
    public override void displayInfo() {
        // Call parent's displayInfo first
        super.displayInfo();
        
        // Add circle-specific information
        System.debug('Radius: ' + this.radius);
        System.debug('Area: ' + this.calculateArea());
        System.debug('Circumference: ' + this.calculatePerimeter());
    }
}
