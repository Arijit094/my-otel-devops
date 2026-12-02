@rem
@rem Copyright 2015 the original author or authors.
@rem
@rem Licensed under the Apache License, Version 2.0 (the "License");
@rem you may not use this file except in compliance with the License.
@rem You may obtain a copy of the License at
@rem
@rem      https://www.apache.org/licenses/LICENSE-2.0
@rem
@rem Unless required by applicable law or agreed to in writing, software
@rem distributed under the License is distributed on an "AS IS" BASIS,
@rem WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
@rem See the License for the specific language governing permissions and
@rem limitations under the License.
@rem
@rem SPDX-License-Identifier: Apache-2.0
@rem

@if "%DEBUG%"=="" @echo off
@rem ##########################################################################
@rem
@rem  Ad startup script for Windows
@rem
@rem ##########################################################################

@rem Set local scope for the variables, and ensure extensions are enabled
setlocal EnableExtensions

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
@rem This is normally unused
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%..

@rem Resolve any "." and ".." in APP_HOME to make it shorter.
for %%i in ("%APP_HOME%") do set APP_HOME=%%~fi

@rem Add default JVM options here. You can also use JAVA_OPTS and AD_OPTS to pass JVM options to this script.
set DEFAULT_JVM_OPTS=

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome

set JAVA_EXE=java.exe
%JAVA_EXE% -version >NUL 2>&1
if %ERRORLEVEL% equ 0 goto execute

1>&2 echo.
1>&2 echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
1>&2 echo.
1>&2 echo Please set the JAVA_HOME variable in your environment to match the
1>&2 echo location of your Java installation.

"%COMSPEC%" /c exit 1
goto exitWithErrorLevel

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto execute

1>&2 echo.
1>&2 echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
1>&2 echo.
1>&2 echo Please set the JAVA_HOME variable in your environment to match the
1>&2 echo location of your Java installation.

"%COMSPEC%" /c exit 1
goto exitWithErrorLevel

:execute
@rem Setup the command line

set CLASSPATH=%APP_HOME%\lib\opentelemetry-demo-ad-0.1.0-SNAPSHOT.jar;%APP_HOME%\lib\grpc-services-1.85.1.jar;%APP_HOME%\lib\flagd-0.15.0.jar;%APP_HOME%\lib\grpc-protobuf-1.85.1.jar;%APP_HOME%\lib\proto-google-common-protos-2.82.0.jar;%APP_HOME%\lib\protobuf-java-util-3.25.9.jar;%APP_HOME%\lib\protobuf-java-4.36.2.jar;%APP_HOME%\lib\javax.annotation-api-1.3.2.jar;%APP_HOME%\lib\grpc-stub-1.85.1.jar;%APP_HOME%\lib\grpc-netty-shaded-1.85.1.jar;%APP_HOME%\lib\opentelemetry-sdk-1.68.0.jar;%APP_HOME%\lib\opentelemetry-instrumentation-annotations-2.34.0.jar;%APP_HOME%\lib\opentelemetry-sdk-trace-1.68.0.jar;%APP_HOME%\lib\opentelemetry-sdk-metrics-1.68.0.jar;%APP_HOME%\lib\opentelemetry-sdk-logs-1.68.0.jar;%APP_HOME%\lib\opentelemetry-sdk-common-1.68.0.jar;%APP_HOME%\lib\opentelemetry-api-1.68.0.jar;%APP_HOME%\lib\log4j-core-2.26.1.jar;%APP_HOME%\lib\sdk-1.23.0.jar;%APP_HOME%\lib\prometheus-metrics-core-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-exporter-httpserver-1.10.0.jar;%APP_HOME%\lib\flagd-core-3.0.0.jar;%APP_HOME%\lib\json-schema-validator-1.5.9.jar;%APP_HOME%\lib\jackson-dataformat-yaml-2.23.0.jar;%APP_HOME%\lib\jackson-databind-2.23.0.jar;%APP_HOME%\lib\jackson-core-2.23.0.jar;%APP_HOME%\lib\prometheus-metrics-tracer-initializer-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-exporter-common-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-exposition-formats-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-exposition-textformats-1.10.0.jar;%APP_HOME%\lib\grpc-protobuf-lite-1.85.1.jar;%APP_HOME%\lib\grpc-util-1.85.1.jar;%APP_HOME%\lib\grpc-core-1.85.1.jar;%APP_HOME%\lib\grpc-context-1.85.1.jar;%APP_HOME%\lib\grpc-api-1.85.1.jar;%APP_HOME%\lib\guava-33.6.0-jre.jar;%APP_HOME%\lib\listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar;%APP_HOME%\lib\semver4j-5.8.0.jar;%APP_HOME%\lib\commons-lang3-3.20.0.jar;%APP_HOME%\lib\jsr305-3.0.2.jar;%APP_HOME%\lib\opentelemetry-context-1.68.0.jar;%APP_HOME%\lib\snakeyaml-2.5.jar;%APP_HOME%\lib\slf4j-api-2.0.19.jar;%APP_HOME%\lib\prometheus-metrics-model-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-config-1.10.0.jar;%APP_HOME%\lib\failureaccess-1.0.3.jar;%APP_HOME%\lib\json-logic-java-1.1.6.jar;%APP_HOME%\lib\gson-2.14.0.jar;%APP_HOME%\lib\itu-1.14.0.jar;%APP_HOME%\lib\error_prone_annotations-2.50.0.jar;%APP_HOME%\lib\commons-codec-1.21.0.jar;%APP_HOME%\lib\flagd-api-1.0.0.jar;%APP_HOME%\lib\prometheus-metrics-tracer-otel-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-tracer-otel-agent-1.10.0.jar;%APP_HOME%\lib\prometheus-metrics-tracer-common-1.10.0.jar;%APP_HOME%\lib\log4j-api-2.26.1.jar;%APP_HOME%\lib\jspecify-1.0.0.jar;%APP_HOME%\lib\j2objc-annotations-3.1.jar;%APP_HOME%\lib\jackson-annotations-2.23.jar;%APP_HOME%\lib\animal-sniffer-annotations-1.27.jar;%APP_HOME%\lib\opentelemetry-common-1.68.0.jar;%APP_HOME%\lib\perfmark-api-0.27.0.jar;%APP_HOME%\lib\annotations-4.1.1.4.jar;%APP_HOME%\lib\commons-collections4-4.5.0.jar


@rem Execute Ad
@rem endlocal doesn't take effect until after the line is parsed and variables are expanded
@rem which allows us to clear the local environment before executing the java command
endlocal & "%JAVA_EXE%" %DEFAULT_JVM_OPTS% %JAVA_OPTS% %AD_OPTS%  -classpath "%CLASSPATH%" oteldemo.AdService %* & call :exitWithErrorLevel & goto exitWithErrorLevel

@rem This label must not be changed. We rely on old scripts being able to jump to this point.
:exitWithErrorLevel
@rem Use "%COMSPEC%" /c exit to allow operators to work properly in scripts
"%COMSPEC%" /c exit %ERRORLEVEL%
