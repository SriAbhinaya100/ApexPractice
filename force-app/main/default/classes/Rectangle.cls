// CHILD CLASS - Rectangle
public class Rectangle extends Shape {
    
    // PROPERTIES specific to Rectangle
    private Decimal length;
    private Decimal width;
    
    // CONSTRUCTOR
    public Rectangle(Decimal length, Decimal width) {
        // Call parent constructor
        super('Rectangle');
        
        // Set rectangle-specific properties
        this.length = length;
        this.width = width;
    }
    
    // OVERRIDE calculateArea method
    // Rectangle area formula: length * width
    public override Decimal calculateArea() {
        Decimal area = this.length * this.width;
        
        return area;
    }
    
    // OVERRIDE calculatePerimeter method
    // Rectangle perimeter formula: 2 * (length + width)
    public override Decimal calculatePerimeter() {
        Decimal perimeter = 2 * (this.length + this.width);
        
        return perimeter;
    }
    
    // OVERRIDE displayInfo method
    public override void displayInfo() {
        super.displayInfo();
        
        System.debug('Length: ' + this.length);
        System.debug('Width: ' + this.width);
        System.debug('Area: ' + this.calculateArea());
        System.debug('Perimeter: ' + this.calculatePerimeter());
    }
}
