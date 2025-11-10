package runners;

import com.intuit.karate.KarateOptions;
import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;

@KarateOptions(tags = "@positive")
public class TaggedRunner {
    @Test
    Karate testTagged() {
        return Karate.run("classpath:features/Posts.feature").tags("@positive");
    }
}
