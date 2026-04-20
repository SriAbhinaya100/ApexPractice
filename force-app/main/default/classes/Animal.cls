// PARENT CLASS (Superclass)
// VIRTUAL keyword allows this class to be extended (inherited)
// Without virtual, other classes cannot inherit from this class
public virtual class Animal {
    
    // PROTECTED properties
    // Protected means accessible in this class AND child classes
    // Not accessible outside the inheritance hierarchy
    
    // Name of the animal
    protected String name;
    
    // Age of the animal
    public Integer age;
    
    // Species of the animal
    protected String species;
    
    // Initializes the animal with basic properties
    public Animal(){
        
    }
    public Animal(String name, Integer age, String species) {
        this.name = name;
        this.age = age;
        this.species = species;
    }
    
    // VIRTUAL METHOD
    // Virtual keyword allows child classes to override this method
    // Provides default implementation that can be customized
    public virtual void makeSound() {
        // Default generic sound
        System.debug(this.name + ' makes a sound');
    }
    
    // VIRTUAL METHOD
    // Can be overridden by child classes
    public virtual void eat() {
        System.debug(this.name + ' is eating');
    }
    
    // REGULAR METHOD
    // Cannot be overridden (not marked as virtual)
    // All animals sleep the same way
    public void sleep() {
        System.debug(this.name + ' is sleeping');
    }
    
    // GETTER METHOD
    // Provides access to protected name property
    public String getName() {
        return this.name;
    }
    
    // METHOD to get animal info
    public virtual String getInfo() {
        return 'Name: ' + this.name + ', Age: ' + this.age + ', Species: ' + this.species;
    }

    public virtual String describe() {
        return 'I am an animal';
    }

}
