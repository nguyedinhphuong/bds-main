package com.javaweb.batdongsan.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.crypto.password.NoOpPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationConverter;
import org.springframework.security.oauth2.server.resource.authentication.JwtGrantedAuthoritiesConverter;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class SecurityConfig {

    @Autowired
    private CustomJwtDecoder customJwtDecoder;

    private static final String[] PUBLIC_POST_ENDPOINT = {
            "/api/users/create", "/api/users/register",
            "/api/auth/log-in", "/api/auth/log-out", "/api/auth/valid-token",
            "/api/auth/refresh",
            "/api/otp", "/api/reset-password"
    };

    private static final String[] PUBLIC_GET_ENDPOINT = {
            "/api/roles/**", "/api/property-categories/**",
            "/api/property-types/**", "/api/property-statuses/**",
            "/api/projects/getAllProjects",
    };

    private static final String[] ADMIN_ENDPOINT = {
            "/api/user_roles/assign",
            "/api/projects/**"
    };

    private static final String[] PROPERTY_ENDPOINT = {
            "/api/properties/**"
    };

    @Bean
    public PasswordEncoder passwordEncoder() {
        return NoOpPasswordEncoder.getInstance();
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http.authorizeHttpRequests(request -> request
                // Các API công khai
                .requestMatchers(HttpMethod.POST, PUBLIC_POST_ENDPOINT).permitAll()
                .requestMatchers(HttpMethod.GET, PUBLIC_GET_ENDPOINT).permitAll()
                .requestMatchers("/api/properties/**").permitAll()

                .requestMatchers( "/api/ai/**").permitAll()

                // Quyền ADMIN
                .requestMatchers(ADMIN_ENDPOINT).hasAnyRole("ADMIN","SUPERADMIN")

                // Quyền bất động sản (Admin và Agent)
                .requestMatchers(PROPERTY_ENDPOINT).hasAnyRole("ADMIN", "SUPERADMIN")

                // Các tài nguyên tĩnh
                .requestMatchers("/favicon.ico", "/resources/**", "/css/**", "/js/**", "/images/**", "/webjars/**").permitAll()

                .requestMatchers("/auth/**", "/api/city/**", "/api/district/**"
                ).permitAll()
                .requestMatchers("/admin/**").hasAnyRole("ADMIN","SUPERADMIN")
                .requestMatchers("/customer/**").hasRole("CUSTOMER")

                .anyRequest().authenticated()
        );

        // Áp dụng JWT cho /api/**
        http.securityMatcher("/api/**")
                .oauth2ResourceServer(oAuth2 -> oAuth2
                        .jwt(jwtConfigurer -> jwtConfigurer
                                .decoder(customJwtDecoder)
                                .jwtAuthenticationConverter(jwtAuthenticationConverter()))
                        .authenticationEntryPoint(new JwtAuthenticationEntryPoint())
                        .accessDeniedHandler(new JwtAccessDeniedHandler())
                );

        http
                .csrf(AbstractHttpConfigurer::disable);
        return http.build();
    }

    @Bean
    public JwtAuthenticationConverter jwtAuthenticationConverter() {
        JwtGrantedAuthoritiesConverter jwtGrantedAuthoritiesConverter = new JwtGrantedAuthoritiesConverter();
        jwtGrantedAuthoritiesConverter.setAuthoritiesClaimName("scope");
        jwtGrantedAuthoritiesConverter.setAuthorityPrefix("ROLE_");

        JwtAuthenticationConverter jwtAuthenticationConverter = new JwtAuthenticationConverter();
        jwtAuthenticationConverter.setJwtGrantedAuthoritiesConverter(jwtGrantedAuthoritiesConverter);
        return jwtAuthenticationConverter;
    }
}
