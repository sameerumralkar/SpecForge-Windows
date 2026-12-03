package dev.specbuilder.security;

import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.forwardedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Every page of the app, opened directly (or reloaded), loads the app, even before signing in: the app shows the sign-in page. */
@SpringBootTest(properties = {
        "specbuilder.seed-sample=false",
        "specforge.auth.enabled=true",
        "specforge.auth.four-eyes=false",
        "specforge.auth.initial-admin-password=Admin-pass-123",
        "specforge.data-dir=target/access-test-data",
        "spring.datasource.url=jdbc:h2:mem:specforge-access-test;DB_CLOSE_DELAY=-1"
})
@AutoConfigureMockMvc
class UiRoutesTest {

    @Autowired
    MockMvc mvc;

    @ParameterizedTest
    @ValueSource(strings = {"/", "/projects/00000000-0000-0000-0000-000000000001/database/tables", "/projects/x/flows",
            "/changes", "/changes/00000000-0000-0000-0000-000000000002", "/admin", "/admin/users", "/reports", "/guide"})
    void opensTheApp(String path) throws Exception {
        mvc.perform(get(path)).andExpect(status().isOk()).andExpect(forwardedUrl("/index.html"));
    }
}
