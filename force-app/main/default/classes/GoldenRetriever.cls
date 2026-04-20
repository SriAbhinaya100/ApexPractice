// USE 3: super in a chain of 3+ classes
public class GoldenRetriever extends Dog {

    public override String describe() {
        // super.describe() calls Dog.describe()
        // Dog.describe() calls Animal.describe() via super
        // Chain: GoldenRetriever → Dog → Animal
        return super.describe() + ', Golden Retriever breed.';
    }
    // Result: 'I am an animal and specifically a dog!, Golden Retriever breed.'
}
