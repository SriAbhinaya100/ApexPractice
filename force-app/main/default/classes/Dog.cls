// CHILD CLASS (Subclass)
// EXTENDS keyword indicates inheritance from Animal class
// Dog inherits all properties and methods from Animal
public virtual class Dog extends Animal {
    
    // ADDITIONAL PROPERTY
    // This property is specific to Dog, not in parent Animal class
    private String breed;
    
    // CONSTRUCTOR
    public Dog(){
        
    }
    // Calls parent constructor using super() keyword
    public Dog(String name, Integer age, String breed) {
        // SUPER keyword calls the parent class constructor
        // Must be the first statement in child constructor
        // Passes name, age, and 'Dog' as species to parent constructor
        super(name, age, 'Dog');
        
        // Set dog-specific property
        this.breed = breed;
    }
    
    // OVERRIDE parent method
    // OVERRIDE keyword indicates this method replaces parent's implementation
    // Must have same signature (name, parameters, return type) as parent method
    public override void makeSound() {
        // Custom implementation for Dog
        System.debug(this.name + ' barks: Woof! Woof!');
    }
    
    // OVERRIDE parent method
    public override void eat() {
        // Custom implementation for Dog
        System.debug(this.name + ' is eating dog food');
    }
    
    // NEW METHOD
    // This method is specific to Dog class
    // Not inherited from parent
    public void fetch() {
        System.debug(this.name + ' is fetching the ball');
    }
    
    // NEW METHOD
    // Dog-specific behavior
    public void wagTail() {
        System.debug(this.name + ' is wagging tail happily');
    }
    
    // OVERRIDE parent method to include breed information
    public override String getInfo() {
        // Call parent's getInfo() using super keyword
        // Then add breed information
        return super.getInfo() + ', Breed: ' + this.breed;
    }

    public virtual override String describe() {
        // super.describe() — call the PARENT version of this method.
        // Gets: 'I am an animal', then we append our own text.
        return super.describe() + ' and specifically a dog!';
    }

}
