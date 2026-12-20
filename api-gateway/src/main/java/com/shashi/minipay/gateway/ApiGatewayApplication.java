package com.shashi.minipay.gateway;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * API Gateway Application - Single entry point for all MiniPay microservices.
 *
 * RESPONSIBILITIES:
 * 1. Route requests to appropriate microservices (auth, order, payment)
 * 2. Validate JWT tokens
 * 3. Enforce rate limiting
 * 4. Propagate correlation IDs for distributed tracing
 * 5. Handle errors centrally
 *
 * TECHNOLOGY: Spring Cloud Gateway (reactive, non-blocking)
 */
@SpringBootApplication
public class ApiGatewayApplication {

	public static void main(String[] args) {
		SpringApplication.run(ApiGatewayApplication.class, args);
	}
}
