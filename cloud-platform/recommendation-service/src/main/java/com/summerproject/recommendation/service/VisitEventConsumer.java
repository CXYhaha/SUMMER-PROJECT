package com.summerproject.recommendation.service;

import com.summerproject.common.VisitEvent;
import com.summerproject.recommendation.config.RabbitConfig;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

@Component
public class VisitEventConsumer {
    public static final String RANKING_KEY = "summerproject:product:visits";
    private final StringRedisTemplate redisTemplate;

    public VisitEventConsumer(StringRedisTemplate redisTemplate) { this.redisTemplate = redisTemplate; }

    @RabbitListener(queues = RabbitConfig.VISIT_QUEUE)
    public void consume(VisitEvent event) {
        String member = event.getProductId() + "|" + event.getProductName();
        redisTemplate.opsForZSet().incrementScore(RANKING_KEY, member, 1D);
    }
}
