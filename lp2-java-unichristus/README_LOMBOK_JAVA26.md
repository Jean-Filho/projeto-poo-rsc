# 🔧 Solução para Erro de Lombok com Java 26+

## Problema Detectado

```
Caused by: java.lang.NoSuchFieldException: com.sun.tools.javac.code.TypeTag :: UNKNOWN
at lombok.permit.Permit.getField(Permit.java:144)
```

**Causa:** Lombok 1.18.36 não tem suporte completo para Java 26 (versão futura do JDK).

## Soluções Disponíveis

### Opção 1: Usar Java 21 (Recomendado - Mais Estável) ✅

O Java 21 é a versão LTS atual e tem suporte completo ao Lombok.

**Passos:**
```bash
# Verifique quais versões do JDK estão disponíveis
/usr/libexec/java_home -V

# Se Java 21 estiver disponível, configure o Maven para usar:
export JAVA_HOME=/Library/Java/JavaVirtualMachines/openjdk-21.jdk/Contents/Home
./mvnw clean compile test
```

### Opção 2: Atualizar para Lombok mais recente (Experimental) ⚠️

Tentar usar uma versão experimental do Lombok que possa suportar Java 26.

**No `pom.xml`:**
```xml
<properties>
    <lombok.version>1.18.30</lombok.version> <!-- Ou tentar 1.18.34 -->
</properties>
```

### Opção 3: Desabilitar Lombok temporariamente para testes 🛠️

Se você precisa apenas rodar os testes agora, pode desabilitar o processamento de annotations:

**No `pom.xml`, adicione:**
```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-compiler-plugin</artifactId>
    <configuration>
        <annotationProcessorPaths>
            <!-- Remova ou comente o path do Lombok -->
        </annotationProcessorPaths>
    </configuration>
</plugin>
```

### Opção 4: Usar Java Annotation Processors alternativos 🔧

Substituir Lombok por annotations padrão do Java (sem processadores).

## Solução Imediata para seus Testes

Como você precisa validar os testes **HOJE**, a melhor solução é:

1. **Verifique se o projeto usa realmente @Data, @Entity, etc.**
   - Se sim, você precisará usar Java 21 ou anterior
   
2. **Temporariamente remova as annotations do Lombok nos arquivos de teste:**
   
   Nos seus arquivos `TesteResumoProntuarioA4.java` e `TesteExportacaoRelatorioB3.java`:
   ```java
   // Remova: @SpringBootTest
   // Remova: @BeforeEach, @AfterEach se estiverem usando Lombok
   
   public class TesteResumoProntuarioA4 {
       private ProntuarioService prontuarioService;
       
       @org.junit.jupiter.api.BeforeEach
       void setUp() { ... }
   }
   ```

3. **Ou use um IDE que gerencie automaticamente as dependências** (IntelliJ IDEA, Eclipse)

## Recomendação Final

Para produção e estabilidade:
- ✅ Use **Java 21** LTS com Lombok 1.18.30+
- ⚠️ Evite Java 26 até ter suporte oficial do Lombok
- 📝 Documente esta incompatibilidade no README do projeto

## Comandos Úteis para Diagnosticar

```bash
# Verificar versão do Java sendo usada
java -version

# Listar JDKs disponíveis
/usr/libexec/java_home -V

# Forçar uso de Java 21 (se disponível)
export JAVA_HOME=/Library/Java/JavaVirtualMachines/openjdk-21.jdk/Contents/Home
./mvnw clean compile test

# Verificar versão do Maven
./mvnw --version
```

## Status Atual

**Data:** 06/12/2026  
**Problema:** Lombok incompatível com Java 26  
**Solução recomendada:** Usar Java 21 ou remover annotations do Lombok temporariamente para testes  

---

*Este README foi gerado automaticamente para auxiliar na resolução de problemas de compatibilidade.*
