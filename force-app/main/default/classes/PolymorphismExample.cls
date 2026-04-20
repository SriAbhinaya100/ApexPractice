public class PolymorphismExample {
    
    public static void demonstratePolymorphism() {
        
        // POLYMORPHISM IN ACTION
        // Store different shape objects in parent type variable
        // This is the essence of polymorphism - one interface, many implementations
        
        // Create a list of Shape objects
        // List can hold any object that extends Shape
        List<Shape> shapes = new List<Shape>();
        
        // Add Circle object to list
        // Circle IS-A Shape (inheritance relationship)
        shapes.add(new Circle(5.0));
        
        // Add Rectangle object to list
        // Rectangle IS-A Shape
        shapes.add(new Rectangle(10.0, 6.0));
        
        // Add Triangle object to list
        // Triangle IS-A Shape
        shapes.add(new Triangle(8.0, 6.0, 8.0, 6.0, 10.0));
        
        // POLYMORPHIC BEHAVIOR
        // Iterate through shapes and call same method
        // Each shape responds differently based on its actual type
        System.debug('=== Calculating Areas for All Shapes ===');
        // ─── instanceof OPERATOR ────────────────────────────────────────────────
        // 'instanceof' tests whether an object is an instance of a given type.
        // Returns true if the object IS of that type (or a subtype).
        // Use ONLY when you must branch based on type — it's a code smell if overused.
        for (Shape shape : shapes) {
            // Call calculateArea() on each shape
            // Even though variable type is Shape (parent),
            // the actual implementation from child class is executed
            // This is RUNTIME POLYMORPHISM
            
            Decimal area = shape.calculateArea();
            System.debug('Area: ' + area);

            // Check the actual runtime type of each shape.
            if (shape instanceof Circle) {
                // Safe to cast — we KNOW it's a Circle at this point.
                Circle c = (Circle) shape;
                System.debug('Circle perimeter: ' + c.calculatePerimeter());

            } else if (shape instanceof Rectangle) {
                Rectangle r = (Rectangle) shape;
                System.debug('Rectangle perimeter: ' + r.calculatePerimeter());
            }
            // Caution: instanceof is true even for PARENT type.
            // Every Circle instanceof BaseShape is TRUE.
            // Every Circle instanceof Circle is TRUE.
            // A BaseShape instanceof Circle is FALSE (unless the actual object IS a Circle).
        }
        
        System.debug('\n=== Displaying Info for All Shapes ===');
        
        // Call displayInfo() on each shape
        for (Shape shape : shapes) {
            shape.displayInfo();
            System.debug('---');
            
            // Each shape displays its own specific information
            // Same method call, different behavior
        }
        
        // DIRECT OBJECT CREATION
        // Create specific shape objects
        Circle myCircle = new Circle(7.0);
        Rectangle myRectangle = new Rectangle(15.0, 8.0);
        
        // Call methods directly
        System.debug('\n=== Direct Method Calls ===');
        System.debug('Circle Area: ' + myCircle.calculateArea());
        System.debug('Rectangle Area: ' + myRectangle.calculateArea());
        
        // POLYMORPHIC METHOD CALL
        // Store in parent type variable
        Shape shape1 = myCircle;
        Shape shape2 = myRectangle;
        
        // Call same method on parent type
        // Executes child class implementation
        System.debug('\n=== Polymorphic Method Calls ===');
        System.debug('Shape 1 Area: ' + shape1.calculateArea()); // Calls Circle's calculateArea()
        System.debug('Shape 2 Area: ' + shape2.calculateArea()); // Calls Rectangle's calculateArea()
        
        // BENEFITS OF POLYMORPHISM DEMONSTRATED:
        // 1. Code Flexibility: Can work with different shapes using same interface
        // 2. Extensibility: Can add new shapes without changing existing code
        // 3. Maintainability: Changes to individual shapes don't affect common code
        // 4. Abstraction: Client code doesn't need to know specific shape type
    }
    
    // METHOD demonstrating polymorphism with parameters
    // Accepts any Shape object (parent type)
    // Works with Circle, Rectangle, Triangle, or any future Shape subclass
    public static void printShapeArea(Shape shape) {
        // This method doesn't know or care about the specific shape type
        // It just calls calculateArea() and the correct implementation is executed
        
        System.debug('Calculating area for shape...');
        Decimal area = shape.calculateArea();
        System.debug('Area: ' + area);
        
        // This is polymorphism - same method works with different object types
    }
}

//Polymorphism allows treating different objects uniformly through a common interface
//Parent type variable can reference child type objects
//Method calls are resolved at runtime based on actual object type
