package runners;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.junit5.Karate.Test;

public class PostsRunner {
    @Test
    Karate testPosts() {
        return Karate.run("classpath:features/Posts.feature");
    }
}
