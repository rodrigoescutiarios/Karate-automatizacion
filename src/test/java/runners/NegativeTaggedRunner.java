package runners;

import com.intuit.karate.KarateOptions;
import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;

@KarateOptions(tags = "@negative")
public class NegativeTaggedRunner {
    @Test
    Karate testTagged() {
        return Karate.run("classpath:features/Posts.feature").tags("@negative");
    }
}
