package com.shashi.minipay.order.client.dto;

import java.math.BigDecimal;

public record CreatePaymentRequest(
        String orderId,
        BigDecimal amount,
        String currency
) {
}
