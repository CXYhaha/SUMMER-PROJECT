package com.summerproject.recommendation.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.amqp.core.*;
import org.springframework.amqp.rabbit.config.SimpleRabbitListenerContainerFactory;
import org.springframework.amqp.rabbit.connection.ConnectionFactory;
import org.springframework.amqp.support.converter.Jackson2JsonMessageConverter;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitConfig {
    public static final String EVENT_EXCHANGE = "summerproject.events";
    public static final String VISIT_QUEUE = "summerproject.product.visit";
    public static final String VISIT_ROUTING_KEY = "product.visit";

    @Bean public TopicExchange eventExchange() { return new TopicExchange(EVENT_EXCHANGE, true, false); }
    @Bean public Queue visitQueue() { return QueueBuilder.durable(VISIT_QUEUE).build(); }
    @Bean public Binding visitBinding(Queue visitQueue, TopicExchange eventExchange) {
        return BindingBuilder.bind(visitQueue).to(eventExchange).with(VISIT_ROUTING_KEY);
    }
    @Bean public Jackson2JsonMessageConverter jsonMessageConverter(ObjectMapper objectMapper) {
        return new Jackson2JsonMessageConverter(objectMapper);
    }
    @Bean public SimpleRabbitListenerContainerFactory rabbitListenerContainerFactory(
            ConnectionFactory factory, Jackson2JsonMessageConverter converter) {
        SimpleRabbitListenerContainerFactory result = new SimpleRabbitListenerContainerFactory();
        result.setConnectionFactory(factory);
        result.setMessageConverter(converter);
        return result;
    }
}
