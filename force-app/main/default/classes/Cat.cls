// ANOTHER CHILD CLASS
// Cat also inherits from Animal
public class Cat extends Animal {
    
    // ADDITIONAL PROPERTY specific to Cat
    private String furColor;
    
    public Cat(String name, Integer age, String furColor) {
        // Call parent constructor
        super(name, age, 'Cat');
        
        // Set cat-specific property
        this.furColor = furColor;
    }
    
    // OVERRIDE parent method with cat-specific implementation
    public override void makeSound() {
        System.debug(this.name + ' meows: Meow! Meow!');
    }
    
    // OVERRIDE parent method
    public override void eat() {
        System.debug(this.name + ' is eating cat food');
    }
    
    // NEW METHOD specific to Cat
    public void scratch() {
        System.debug(this.name + ' is scratching the furniture');
    }
    
    // NEW METHOD specific to Cat
    public void purr() {
        System.debug(this.name + ' is purring contentedly');
    }
    
    // OVERRIDE parent method
    public override String getInfo() {
        return super.getInfo() + ', Fur Color: ' + this.furColor;
    }
}
