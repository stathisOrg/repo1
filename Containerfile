
# -- using docker hub

# Change this line in your Stage 1
#FROM docker.io/library/eclipse-temurin:17-jdk-jammy AS build

# Change this line in your Stage 2
#FROM docker.io/library/eclipse-temurin:17-jre-jammy

## --- Stage 1: Build --- Not using NEXUS mirror
## The UBI OpenJDK image comes with Maven pre-installed
#FROM registry.access.redhat.com/ubi8/openjdk-17:1.20 AS build
#WORKDIR /project
#
## Switch to root temporarily to handle file permissions
#USER root
#
## 1. Copy only the pom.xml first
#COPY pom.xml ./
#
#
## 2. Download dependencies (This layer is cached unless pom.xml changes)
#RUN mvn dependency:go-offline -B

## 3. Copy the source code and build the uber-jar
#COPY src src
#RUN mvn package -Dquarkus.package.type=uber-jar -DskipTests -B


# --- Stage 1: Build --- USING NEXUS MIRROR
FROM registry.access.redhat.com/ubi8/openjdk-17:1.20 AS build
WORKDIR /project
USER root

COPY settings.xml ./
COPY pom.xml ./

# Using the secret name 'nexus_pass' from the podman database
# We mount it and immediately use it in the same shell command
RUN --mount=type=secret,id=nexus_pass \
    export NEXUS_PASS=$(cat /run/secrets/nexus_pass) && \
    mvn dependency:go-offline -B -s settings.xml -DNEXUS_PASS=$NEXUS_PASS

COPY src src
RUN --mount=type=secret,id=nexus_pass \
    export NEXUS_PASS=$(cat /run/secrets/nexus_pass) && \
    mvn package -Dquarkus.package.type=uber-jar -DskipTests -B -s settings.xml -DNEXUS_PASS=$NEXUS_PASS


# --- Stage 2: Runtime ---
FROM registry.access.redhat.com/ubi8/openjdk-17-runtime:1.20
WORKDIR /work/

# Copy the built jar from the build stage
COPY --from=build /project/target/*-runner.jar /work/application.jar

# Use the standard non-privileged user (185) provided by UBI
USER 185

# Entrypoint for CLI arguments
ENTRYPOINT ["java", "-jar", "/work/application.jar"]
