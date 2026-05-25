package com.villagemart.config;

import java.util.Map;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.autoconfigure.jdbc.DataSourceProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.orm.jpa.vendor.HibernateJpaVendorAdapter;
import org.springframework.transaction.PlatformTransactionManager;

import jakarta.persistence.EntityManagerFactory;

@Configuration
@EnableJpaRepositories(
        basePackages = "com.villagemart.repository.order",   // 👈 ORDER repositories only
        entityManagerFactoryRef = "orderEntityManagerFactory",
        transactionManagerRef = "orderTransactionManager"
)
public class OrderDBConfig {

    // ORDER DATASOURCE PROPERTIES
    @Bean
    @Qualifier("orderDataSourceProperties")
    public DataSourceProperties orderDataSourceProperties() {
        DataSourceProperties props = new DataSourceProperties();
        props.setUrl("jdbc:mysql://localhost:3306/villagemart");
        props.setUsername("root");
        props.setPassword("admin");
        props.setDriverClassName("com.mysql.cj.jdbc.Driver");
        return props;
    }

    // ORDER DATASOURCE
    @Bean(name = "orderDataSource")
    public DataSource orderDataSource(
            @Qualifier("orderDataSourceProperties") DataSourceProperties props) {
        return props.initializeDataSourceBuilder().build();
    }

    // ORDER ENTITY MANAGER
    @Bean(name = "orderEntityManagerFactory")
    public LocalContainerEntityManagerFactoryBean orderEntityManagerFactory(
            @Qualifier("orderDataSource") DataSource dataSource) {

        LocalContainerEntityManagerFactoryBean emf =
                new LocalContainerEntityManagerFactoryBean();

        emf.setDataSource(dataSource);

        // ✅ ONLY ORDER-RELATED ENTITIES
        emf.setPackagesToScan(
                "com.villagemart.model.Address",
                "com.villagemart.model.Orders",
                "com.villagemart.model.Cart",
                "com.villagemart.model.Product"
        );

        emf.setJpaVendorAdapter(new HibernateJpaVendorAdapter());

        emf.setJpaPropertyMap(Map.of(
                "hibernate.hbm2ddl.auto", "update",
                "hibernate.show_sql", "true"
        ));

        return emf;
    }

    // ORDER TRANSACTION MANAGER
    @Bean(name = "orderTransactionManager")
    public PlatformTransactionManager orderTransactionManager(
            @Qualifier("orderEntityManagerFactory") EntityManagerFactory emf) {
        return new JpaTransactionManager(emf);
    }
}
