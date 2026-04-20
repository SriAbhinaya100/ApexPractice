// ─── RUNTIME POLYMORPHISM (Override) ────────────────────────────────────
// A variable's DECLARED TYPE is Shape.
// The ACTUAL OBJECT stored in it could be Circle, Rectangle, or Triangle.
// When area() is called, Apex looks at the ACTUAL type at runtime,
// not the declared type. This is runtime polymorphism.

// VIRTUAL BASE CLASS

public virtual class Shape {
    
    // Protected property for shape name
    protected String shapeName;
    
    // CONSTRUCTOR
    public Shape(String name) {
        this.shapeName = name;
    }
    
    // VIRTUAL METHOD
    // Each shape will calculate area differently
    // This is a placeholder that child classes will override
    public virtual Decimal calculateArea() {
        // Default implementation returns 0
        return 0;
    }
    
    // VIRTUAL METHOD
    // Each shape will calculate perimeter differently
    public virtual Decimal calculatePerimeter() {
        return 0;
    }
    
    // VIRTUAL METHOD
    // Display shape information
    public virtual void displayInfo() {
        System.debug('Shape: ' + this.shapeName);
    }
}
