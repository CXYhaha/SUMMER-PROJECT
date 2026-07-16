package com.summerproject.infra;

import redis.embedded.RedisServer;

import java.util.concurrent.CountDownLatch;

public class RedisLauncher {
    public static void main(String[] args) throws Exception {
        RedisServer server = RedisServer.builder()
                .port(6379)
                .setting("maxheap 128M")
                .setting("maxmemory 64M")
                .setting("save \"\"")
                .build();
        server.start();
        Runtime.getRuntime().addShutdownHook(new Thread(server::stop));
        System.out.println("Portable Redis is listening on 127.0.0.1:6379");
        new CountDownLatch(1).await();
    }
}
