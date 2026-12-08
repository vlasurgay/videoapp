package videoapp.web.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.util.List;

@ConfigurationProperties(prefix = "web.common")
public record WebProperties(
        List<String> corsAllowedOrigins
) {
}
