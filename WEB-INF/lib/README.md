# JAR Files Directory

This directory should contain the following JAR files for the hotel management system:

## Required JAR Files:

1. **servlet-api.jar** (or jakarta.servlet-api.jar for newer versions)
   - Provides javax.servlet classes
   - Download from: https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/javax.servlet-api-4.0.1.jar
   - Alternative: https://repo1.maven.org/maven2/jakarta/servlet/jakarta.servlet-api/5.0.0/jakarta.servlet-api-5.0.0.jar

2. **mysql-connector-java.jar**
   - Provides MySQL database connectivity
   - Download from: https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.33/mysql-connector-java-8.0.33.jar
   - Alternative: Use newer version 8.0.33 or 8.0.28

## Installation Instructions:

1. Download the JAR files from the URLs above
2. Place them in this WEB-INF/lib directory
3. If using an IDE, add them to your project's classpath
4. If deploying to Tomcat, the lib directory will be automatically included

## Alternative: Maven Dependencies

If you prefer using Maven, add these dependencies to your pom.xml:

```xml
<dependencies>
    <!-- Servlet API -->
    <dependency>
        <groupId>javax.servlet</groupId>
        <artifactId>javax.servlet-api</artifactId>
        <version>4.0.1</version>
        <scope>provided</scope>
    </dependency>
    
    <!-- MySQL Connector -->
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <version>8.0.33</version>
    </dependency>
</dependencies>
```

## After Adding JARs:

Once these JAR files are in place, all servlet compilation errors should be resolved and the application should compile and run successfully.
