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
        basePackages = "com.villagemart.repository",
        entityManagerFactoryRef = "userEntityManagerFactory",
        transactionManagerRef = "userTransactionManager"
)
public class UserDBConfig {

    // ✅ USER DATASOURCE PROPERTIES (THIS FIXES jdbcUrl ERROR)
    @Bean
    @Qualifier("userDataSourceProperties")
    public DataSourceProperties userDataSourceProperties() {
        DataSourceProperties props = new DataSourceProperties();
        props.setUrl("jdbc:mysql://localhost:3306/villagemart");
        props.setUsername("root");
        props.setPassword("admin");
        props.setDriverClassName("com.mysql.cj.jdbc.Driver");
        return props;
    }

    // ✅ REAL USER DATASOURCE
    @Bean(name = "userDataSource")
    public DataSource userDataSource(
            @Qualifier("userDataSourceProperties") DataSourceProperties props) {
        return props.initializeDataSourceBuilder().build();
    }

    // ✅ USER ENTITY MANAGER
    @Bean(name = "userEntityManagerFactory")
    public LocalContainerEntityManagerFactoryBean userEntityManagerFactory(
            @Qualifier("userDataSource") DataSource dataSource) {

        LocalContainerEntityManagerFactoryBean emf = new LocalContainerEntityManagerFactoryBean();
        emf.setDataSource(dataSource);
        emf.setPackagesToScan("com.villagemart.model");
        emf.setJpaVendorAdapter(new HibernateJpaVendorAdapter());

        emf.setJpaPropertyMap(Map.of(
                "hibernate.hbm2ddl.auto", "update",
                "hibernate.dialect", "org.hibernate.dialect.MySQLDialect",
                "hibernate.show_sql", "true"
        ));

        return emf;
    }

    // ✅ USER TRANSACTION MANAGER
    @Bean(name = "userTransactionManager")
    public PlatformTransactionManager userTransactionManager(
            @Qualifier("userEntityManagerFactory") EntityManagerFactory emf) {
        return new JpaTransactionManager(emf);
    }
}
