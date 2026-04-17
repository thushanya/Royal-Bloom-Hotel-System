# Quick Fix for Servlet Errors

## Simple Solution (No Maven Required)

### Step 1: Download These 2 Files
1. **servlet-api.jar**: 
   - URL: https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/javax.servlet-api-4.0.1.jar
   
2. **mysql-connector-java.jar**:
   - URL: https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.33/mysql-connector-java-8.0.33.jar

### Step 2: Place JAR Files
Move both files to: `d:\hotelsystem\WEB-INF\lib\`

### Step 3: Add to IDE Classpath

**For IntelliJ IDEA:**
1. File → Project Structure → Modules
2. Click "+" → JARs or directories
3. Select both JAR files from WEB-INF\lib\
4. Apply → OK

**For Eclipse:**
1. Right-click project → Properties → Java Build Path
2. Libraries tab → Add External JARs
3. Select both JAR files
4. Apply → Close

**For VS Code:**
1. Create `.vscode/settings.json`:
```json
{
    "java.project.referencedLibraries": [
        "WEB-INF/lib/*.jar"
    ]
}
```

### Result
All servlet compilation errors will be fixed instantly!
