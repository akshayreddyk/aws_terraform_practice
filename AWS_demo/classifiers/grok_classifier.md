# AWS Glue Grok Classifier Examples

This guide provides comprehensive examples of different log formats and their corresponding AWS Glue Grok classifier configurations, along with realistic sample data and Grok patterns for each scenario.

## 1. Apache Web Server Access Logs

**Use case:** Web server access log analysis, traffic monitoring

**Configuration:**
```python
{
    'Name': 'apache-access-log-classifier',
    'Classification': 'apache-access-log',
    'GrokPattern': '%{COMBINEDAPACHELOG}'
}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "apache_access" {
  name = "apache-access-log-classifier"
  
  grok_classifier {
    classification = "apache-access-log"
    grok_pattern   = "%{COMBINEDAPACHELOG}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "web-access-logs"
    LogType     = "apache"
  }
}
```

**File: access.log**
```log
192.168.1.100 - - [15/Jan/2024:10:15:30 +0000] "GET /products/laptop-pro HTTP/1.1" 200 4512 "https://google.com/search" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
10.0.1.25 - john.doe [15/Jan/2024:10:16:45 +0000] "POST /api/v1/orders HTTP/1.1" 201 256 "https://shop.example.com/checkout" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.1 Safari/605.1.15"
172.16.0.50 - - [15/Jan/2024:10:17:22 +0000] "GET /images/product-001.jpg HTTP/1.1" 200 125847 "https://shop.example.com/products/gaming-laptop" "Mozilla/5.0 (iPhone; CPU iPhone OS 17_1 like Mac OS X) AppleWebKit/605.1.15"
192.168.1.200 - admin [15/Jan/2024:10:18:10 +0000] "DELETE /api/v1/products/123 HTTP/1.1" 204 0 "-" "curl/7.68.0"
203.0.113.45 - - [15/Jan/2024:10:19:33 +0000] "GET /favicon.ico HTTP/1.1" 404 1247 "https://shop.example.com/" "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
```

## 2. Nginx Access Logs

**Use case:** Nginx web server monitoring, performance analysis

**Configuration:**
```python
{
    'Name': 'nginx-access-log-classifier',
    'Classification': 'nginx-access-log',
    'GrokPattern': '%{NGINXACCESS}'
}
```

**Custom Grok Pattern:**
```grok
NGINXACCESS %{IPORHOST:remote_addr} - %{DATA:remote_user} \[%{HTTPDATE:time_local}\] \"%{WORD:request_method} %{DATA:request_uri} HTTP/%{NUMBER:http_version}\" %{INT:status} %{INT:body_bytes_sent} \"%{DATA:http_referer}\" \"%{DATA:http_user_agent}\" \"%{DATA:http_x_forwarded_for}\" rt=%{NUMBER:request_time} uct=\"%{DATA:upstream_connect_time}\" uht=\"%{DATA:upstream_header_time}\" urt=\"%{DATA:upstream_response_time}\"
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "nginx_access" {
  name = "nginx-access-log-classifier"
  
  grok_classifier {
    classification = "nginx-access-log"
    grok_pattern   = "%{IPORHOST:remote_addr} - %{DATA:remote_user} \\[%{HTTPDATE:time_local}\\] \\\"%{WORD:request_method} %{DATA:request_uri} HTTP/%{NUMBER:http_version}\\\" %{INT:status} %{INT:body_bytes_sent} \\\"%{DATA:http_referer}\\\" \\\"%{DATA:http_user_agent}\\\" \\\"%{DATA:http_x_forwarded_for}\\\" rt=%{NUMBER:request_time} uct=\\\"%{DATA:upstream_connect_time}\\\" uht=\\\"%{DATA:upstream_header_time}\\\" urt=\\\"%{DATA:upstream_response_time}\\\""
  }
  
  tags = {
    Environment = "production"
    Purpose     = "web-access-logs"
    LogType     = "nginx"
  }
}
```

**File: nginx_access.log**
```log
192.168.1.100 - - [15/Jan/2024:10:15:30 +0000] "GET /api/v1/users HTTP/1.1" 200 1024 "https://app.example.com/dashboard" "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" "203.0.113.1" rt=0.045 uct="0.002" uht="0.015" urt="0.028"
10.0.1.25 - - [15/Jan/2024:10:16:45 +0000] "POST /api/v1/login HTTP/1.1" 200 512 "https://app.example.com/login" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)" "-" rt=0.125 uct="0.005" uht="0.045" urt="0.075"
172.16.0.50 - - [15/Jan/2024:10:17:22 +0000] "GET /health HTTP/1.1" 200 23 "-" "kube-probe/1.28" "-" rt=0.001 uct="0.000" uht="0.001" urt="0.000"
192.168.1.200 - user123 [15/Jan/2024:10:18:10 +0000] "PUT /api/v1/profile HTTP/1.1" 200 2048 "https://app.example.com/settings" "curl/7.68.0" "198.51.100.1" rt=0.089 uct="0.003" uht="0.025" urt="0.061"
```

## 3. Application Logs (Java/Spring Boot)

**Use case:** Application monitoring, error tracking, performance analysis

**Configuration:**
```python
{
    'Name': 'spring-boot-log-classifier',
    'Classification': 'spring-boot-log',
    'GrokPattern': '%{TIMESTAMP_ISO8601:timestamp} %{LOGLEVEL:level} %{INT:pid} --- \\[%{DATA:thread}\\] %{DATA:logger} : %{GREEDYDATA:message}'
}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "spring_boot_logs" {
  name = "spring-boot-log-classifier"
  
  grok_classifier {
    classification = "spring-boot-log"
    grok_pattern   = "%{TIMESTAMP_ISO8601:timestamp} %{LOGLEVEL:level} %{INT:pid} --- \\[%{DATA:thread}\\] %{DATA:logger} : %{GREEDYDATA:message}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "application-logs"
    LogType     = "spring-boot"
  }
}
```

**File: application.log**
```log
2024-01-15 10:15:30.123 INFO 1234 --- [main] com.example.Application : Starting Application v2.1.0 on prod-server-01 with PID 1234
2024-01-15 10:15:31.456 INFO 1234 --- [main] com.example.config.DatabaseConfig : Initialized connection pool with 10 connections
2024-01-15 10:15:32.789 INFO 1234 --- [main] com.example.Application : Started Application in 2.666 seconds (JVM running for 3.123)
2024-01-15 10:16:45.012 INFO 1234 --- [http-nio-8080-exec-1] com.example.controller.UserController : User authentication successful for userId: 12345
2024-01-15 10:16:46.234 WARN 1234 --- [http-nio-8080-exec-2] com.example.service.OrderService : Order processing time exceeded threshold: 1250ms for orderId: ORD-001
2024-01-15 10:17:22.567 ERROR 1234 --- [http-nio-8080-exec-3] com.example.repository.ProductRepository : Database connection timeout occurred
2024-01-15 10:17:22.890 ERROR 1234 --- [http-nio-8080-exec-3] com.example.exception.GlobalExceptionHandler : java.sql.SQLException: Connection timed out after 30 seconds
2024-01-15 10:18:10.123 INFO 1234 --- [scheduler-1] com.example.service.CacheService : Cache cleanup completed, removed 145 expired entries
2024-01-15 10:19:33.456 DEBUG 1234 --- [http-nio-8080-exec-4] com.example.security.JwtAuthenticationFilter : JWT token validated for user: alice@example.com
```

## 4. AWS CloudTrail Logs

**Use case:** AWS API call monitoring, security auditing, compliance

**Configuration:**
```python
{
    'Name': 'cloudtrail-log-classifier',
    'Classification': 'cloudtrail-log',
    'GrokPattern': '%{TIMESTAMP_ISO8601:eventTime} %{DATA:awsRegion} %{DATA:eventName} %{DATA:eventSource} %{DATA:userIdentity} %{DATA:sourceIPAddress} %{GREEDYDATA:additionalEventData}'
}
```

**Custom Grok Pattern for CloudTrail:**
```grok
CLOUDTRAIL \{\"eventVersion\":\"%{DATA:eventVersion}\",\"userIdentity\":\{\"type\":\"%{DATA:userType}\",\"principalId\":\"%{DATA:principalId}\",\"arn\":\"%{DATA:userArn}\",\"accountId\":\"%{DATA:accountId}\",\"userName\":\"%{DATA:userName}\"\},\"eventTime\":\"%{TIMESTAMP_ISO8601:eventTime}\",\"eventSource\":\"%{DATA:eventSource}\",\"eventName\":\"%{DATA:eventName}\",\"awsRegion\":\"%{DATA:awsRegion}\",\"sourceIPAddress\":\"%{IPORHOST:sourceIPAddress}\"%{GREEDYDATA:rest}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "cloudtrail_logs" {
  name = "cloudtrail-log-classifier"
  
  grok_classifier {
    classification = "cloudtrail-log"
    grok_pattern   = "\\{\\\"eventVersion\\\":\\\"%{DATA:eventVersion}\\\",\\\"userIdentity\\\":\\{\\\"type\\\":\\\"%{DATA:userType}\\\",\\\"principalId\\\":\\\"%{DATA:principalId}\\\",\\\"arn\\\":\\\"%{DATA:userArn}\\\",\\\"accountId\\\":\\\"%{DATA:accountId}\\\",\\\"userName\\\":\\\"%{DATA:userName}\\\"\\},\\\"eventTime\\\":\\\"%{TIMESTAMP_ISO8601:eventTime}\\\",\\\"eventSource\\\":\\\"%{DATA:eventSource}\\\",\\\"eventName\\\":\\\"%{DATA:eventName}\\\",\\\"awsRegion\\\":\\\"%{DATA:awsRegion}\\\",\\\"sourceIPAddress\\\":\\\"%{IPORHOST:sourceIPAddress}\\\"%{GREEDYDATA:rest}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "aws-audit-logs"
    LogType     = "cloudtrail"
  }
}
```

**File: cloudtrail.log**
```json
{"eventVersion":"1.08","userIdentity":{"type":"IAMUser","principalId":"AIDACKCEVSQ6C2EXAMPLE","arn":"arn:aws:iam::123456789012:user/john.doe","accountId":"123456789012","userName":"john.doe"},"eventTime":"2024-01-15T10:15:30Z","eventSource":"ec2.amazonaws.com","eventName":"RunInstances","awsRegion":"us-east-1","sourceIPAddress":"203.0.113.12","userAgent":"aws-cli/2.9.21 Python/3.11.1 Linux/5.4.0-1043-aws exec-env/CloudShell exe/x86_64.ubuntu.20","requestParameters":{"instancesSet":{"items":[{"imageId":"ami-0abcdef1234567890","minCount":1,"maxCount":1,"instanceType":"t3.micro"}]}},"responseElements":{"instancesSet":{"items":[{"instanceId":"i-1234567890abcdef0","imageId":"ami-0abcdef1234567890","state":{"code":0,"name":"pending"},"privateDnsName":"","amiLaunchIndex":0,"instanceType":"t3.micro","launchTime":"2024-01-15T10:15:30.000Z"}]}},"requestID":"12345678-1234-1234-1234-123456789012","eventID":"87654321-4321-4321-4321-210987654321","eventType":"AwsApiCall","recipientAccountId":"123456789012","serviceEventDetails":{"responseElements":null}}
{"eventVersion":"1.08","userIdentity":{"type":"AssumedRole","principalId":"AROACKCEVSQ6C2EXAMPLE:lambda-execution","arn":"arn:aws:sts::123456789012:assumed-role/lambda-execution-role/lambda-execution","accountId":"123456789012"},"eventTime":"2024-01-15T10:16:45Z","eventSource":"s3.amazonaws.com","eventName":"GetObject","awsRegion":"us-east-1","sourceIPAddress":"10.0.1.100","userAgent":"aws-cli/2.9.21","requestParameters":{"bucketName":"my-data-bucket","key":"data/2024/01/15/events.json"},"responseElements":null,"requestID":"87654321-4321-4321-4321-123456789012","eventID":"12345678-1234-1234-1234-210987654321","eventType":"AwsApiCall","recipientAccountId":"123456789012"}
```

## 5. System Logs (Syslog)

**Use case:** System monitoring, security events, infrastructure logs

**Configuration:**
```python
{
    'Name': 'syslog-classifier',
    'Classification': 'syslog',
    'GrokPattern': '%{SYSLOGTIMESTAMP:timestamp} %{IPORHOST:host} %{DATA:program}(?:\\[%{POSINT:pid}\\])?: %{GREEDYDATA:message}'
}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "syslog" {
  name = "syslog-classifier"
  
  grok_classifier {
    classification = "syslog"
    grok_pattern   = "%{SYSLOGTIMESTAMP:timestamp} %{IPORHOST:host} %{DATA:program}(?:\\[%{POSINT:pid}\\])?: %{GREEDYDATA:message}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "system-logs"
    LogType     = "syslog"
  }
}
```

**File: syslog**
```log
Jan 15 10:15:30 web-server-01 systemd[1]: Started Daily apt download activities.
Jan 15 10:16:45 web-server-01 kernel: [12345.678] Out of memory: Kill process 1234 (java) score 123 or sacrifice child
Jan 15 10:17:22 web-server-01 sshd[5678]: Accepted publickey for ubuntu from 203.0.113.1 port 54321 ssh2: RSA SHA256:abc123def456
Jan 15 10:18:10 web-server-01 cron[9012]: (root) CMD (test -x /usr/sbin/anacron || ( cd / && run-parts --report /etc/cron.daily ))
Jan 15 10:19:33 web-server-01 systemd[1]: Stopping Daily apt download activities.
Jan 15 10:20:15 db-server-01 mysqld[3456]: 2024-01-15T10:20:15.123456Z 0 [Warning] [MY-013360] [Server] Plugin mysql_native_password reported: ''mysql_native_password' is deprecated'
Jan 15 10:21:44 lb-server-01 haproxy[7890]: 192.168.1.100:54321 [15/Jan/2024:10:21:44.123] frontend main backend web_servers/web-01 0/0/1/2/3 200 1024 - - ---- 1/1/0/0/0 0/0 "GET /health HTTP/1.1"
```

## 6. Database Logs (MySQL)

**Use case:** Database monitoring, query analysis, performance tuning

**Configuration:**
```python
{
    'Name': 'mysql-log-classifier',
    'Classification': 'mysql-log',
    'GrokPattern': '%{TIMESTAMP_ISO8601:timestamp} %{INT:thread_id} \\[%{DATA:log_level}\\] %{GREEDYDATA:message}'
}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "mysql_logs" {
  name = "mysql-log-classifier"
  
  grok_classifier {
    classification = "mysql-log"
    grok_pattern   = "%{TIMESTAMP_ISO8601:timestamp} %{INT:thread_id} \\[%{DATA:log_level}\\] %{GREEDYDATA:message}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "database-logs"
    LogType     = "mysql"
  }
}
```

**File: mysql-error.log**
```log
2024-01-15T10:15:30.123456Z 0 [System] [MY-010116] [Server] /usr/sbin/mysqld (mysqld 8.0.35-0ubuntu0.20.04.1) starting as process 1234
2024-01-15T10:15:31.456789Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started.
2024-01-15T10:15:32.789012Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended.
2024-01-15T10:15:33.012345Z 0 [System] [MY-010229] [Server] Starting crash recovery...
2024-01-15T10:15:33.345678Z 0 [System] [MY-010232] [Server] Crash recovery finished.
2024-01-15T10:16:45.678901Z 8 [Note] [MY-000000] [Server] Aborted connection 8 to db: 'ecommerce' user: 'app_user' host: '192.168.1.100' (Got an error reading communication packets)
2024-01-15T10:17:22.901234Z 12 [Warning] [MY-013360] [Server] Plugin mysql_native_password reported: ''mysql_native_password' is deprecated and will be removed in a future release. Please use caching_sha2_password instead'
2024-01-15T10:18:10.234567Z 15 [Error] [MY-000000] [Server] Access denied for user 'backup_user'@'10.0.1.50' (using password: YES)
2024-01-15T10:19:33.567890Z 0 [Note] [MY-011089] [Server] Data dictionary upgrade from MySQL 5.7 in progress
```

## 7. Load Balancer Logs (ELB)

**Use case:** Load balancer monitoring, traffic analysis, performance optimization

**Configuration:**
```python
{
    'Name': 'elb-access-log-classifier',
    'Classification': 'elb-access-log',
    'GrokPattern': '%{TIMESTAMP_ISO8601:timestamp} %{DATA:elb} %{IPORHOST:client_ip}:%{INT:client_port} %{IPORHOST:backend_ip}:%{INT:backend_port} %{NUMBER:request_processing_time} %{NUMBER:backend_processing_time} %{NUMBER:response_processing_time} %{INT:elb_status_code} %{INT:backend_status_code} %{INT:received_bytes} %{INT:sent_bytes} \"%{DATA:request}\" \"%{DATA:user_agent}\" %{DATA:ssl_cipher} %{DATA:ssl_protocol}'
}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "elb_access_logs" {
  name = "elb-access-log-classifier"
  
  grok_classifier {
    classification = "elb-access-log"
    grok_pattern   = "%{TIMESTAMP_ISO8601:timestamp} %{DATA:elb} %{IPORHOST:client_ip}:%{INT:client_port} %{IPORHOST:backend_ip}:%{INT:backend_port} %{NUMBER:request_processing_time} %{NUMBER:backend_processing_time} %{NUMBER:response_processing_time} %{INT:elb_status_code} %{INT:backend_status_code} %{INT:received_bytes} %{INT:sent_bytes} \\\"%{DATA:request}\\\" \\\"%{DATA:user_agent}\\\" %{DATA:ssl_cipher} %{DATA:ssl_protocol}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "load-balancer-logs"
    LogType     = "elb"
  }
}
```

**File: elb_access.log**
```log
2024-01-15T10:15:30.123456Z my-loadbalancer 192.168.1.100:54321 10.0.1.20:8080 0.000086 0.002543 0.000067 200 200 0 2326 "GET https://api.example.com:443/v1/users HTTP/1.1" "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" ECDHE-RSA-AES128-GCM-SHA256 TLSv1.2
2024-01-15T10:16:45.456789Z my-loadbalancer 203.0.113.1:43210 10.0.1.21:8080 0.000123 0.005432 0.000089 200 200 512 1024 "POST https://api.example.com:443/v1/orders HTTP/1.1" "curl/7.68.0" ECDHE-RSA-AES256-GCM-SHA384 TLSv1.3
2024-01-15T10:17:22.789012Z my-loadbalancer 198.51.100.50:12345 - - - - - 503 - 0 0 "GET https://api.example.com:443/v1/health HTTP/1.1" "kube-probe/1.28" - -
2024-01-15T10:18:10.012345Z my-loadbalancer 172.16.0.25:65432 10.0.1.22:8080 0.000234 0.125678 0.000123 200 200 2048 4096 "PUT https://api.example.com:443/v1/profile HTTP/1.1" "axios/1.6.2" ECDHE-RSA-AES128-GCM-SHA256 TLSv1.2
```

## 8. Custom Application Logs

**Use case:** Custom application monitoring, business metrics

**Configuration:**
```python
{
    'Name': 'custom-app-log-classifier',
    'Classification': 'custom-app-log',
    'GrokPattern': '\\[%{TIMESTAMP_ISO8601:timestamp}\\] %{LOGLEVEL:level} %{DATA:component} - %{DATA:event_type}: %{GREEDYDATA:details}'
}
```

**Terraform Configuration:**
```hcl
resource "aws_glue_classifier" "custom_app_logs" {
  name = "custom-app-log-classifier"
  
  grok_classifier {
    classification = "custom-app-log"
    grok_pattern   = "\\[%{TIMESTAMP_ISO8601:timestamp}\\] %{LOGLEVEL:level} %{DATA:component} - %{DATA:event_type}: %{GREEDYDATA:details}"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "custom-application-logs"
    LogType     = "custom"
  }
}
```

**File: app.log**
```log
[2024-01-15T10:15:30.123Z] INFO PaymentProcessor - PAYMENT_SUCCESS: orderId=ORD-001, amount=1299.99, currency=USD, paymentMethod=credit_card, transactionId=TXN-ABC123
[2024-01-15T10:16:45.456Z] WARN InventoryManager - LOW_STOCK_ALERT: productId=PROD-001, currentStock=5, reorderLevel=10, category=electronics
[2024-01-15T10:17:22.789Z] ERROR AuthenticationService - LOGIN_FAILED: userId=user123, reason=invalid_password, ipAddress=192.168.1.100, attempts=3
[2024-01-15T10:18:10.012Z] INFO OrderProcessor - ORDER_CREATED: orderId=ORD-002, customerId=CUST-456, itemCount=3, totalAmount=599.97, shippingAddress=Boston_MA
[2024-01-15T10:19:33.345Z] DEBUG CacheManager - CACHE_HIT: key=user_session_789, ttl=3600, accessCount=15, lastAccess=2024-01-15T10:19:33Z
[2024-01-15T10:20:55.678Z] INFO RecommendationEngine - RECOMMENDATION_GENERATED: userId=user456, algorithm=collaborative_filtering, itemCount=10, processingTime=45ms
[2024-01-15T10:21:44.901Z] ERROR EmailService - EMAIL_SEND_FAILED: recipient=customer@example.com, template=order_confirmation, errorCode=SMTP_TIMEOUT, retryAttempt=2
```

## Complete Terraform Module for Grok Classifiers

### main.tf
```hcl
terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
  
  default_tags {
    tags = {
      Project     = "glue-grok-classifiers"
      ManagedBy   = "terraform"
      Environment = var.environment
    }
  }
}

# Local variables for common configurations
locals {
  common_tags = {
    Project     = "glue-grok-classifiers"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
  
  grok_classifiers = {
    apache_access = {
      name           = "apache-access-log-classifier"
      classification = "apache-access-log"
      grok_pattern   = "%{COMBINEDAPACHELOG}"
      purpose        = "web-access-logs"
      log_type       = "apache"
    }
    nginx_access = {
      name           = "nginx-access-log-classifier"
      classification = "nginx-access-log"
      grok_pattern   = "%{IPORHOST:remote_addr} - %{DATA:remote_user} \\[%{HTTPDATE:time_local}\\] \\\"%{WORD:request_method} %{DATA:request_uri} HTTP/%{NUMBER:http_version}\\\" %{INT:status} %{INT:body_bytes_sent} \\\"%{DATA:http_referer}\\\" \\\"%{DATA:http_user_agent}\\\" \\\"%{DATA:http_x_forwarded_for}\\\" rt=%{NUMBER:request_time}"
      purpose        = "web-access-logs"
      log_type       = "nginx"
    }
    spring_boot = {
      name           = "spring-boot-log-classifier"
      classification = "spring-boot-log"
      grok_pattern   = "%{TIMESTAMP_ISO8601:timestamp} %{LOGLEVEL:level} %{INT:pid} --- \\[%{DATA:thread}\\] %{DATA:logger} : %{GREEDYDATA:message}"
      purpose        = "application-logs"
      log_type       = "spring-boot"
    }
    cloudtrail = {
      name           = "cloudtrail-log-classifier"
      classification = "cloudtrail-log"
      grok_pattern   = "\\{\\\"eventVersion\\\":\\\"%{DATA:eventVersion}\\\",\\\"userIdentity\\\":\\{\\\"type\\\":\\\"%{DATA:userType}\\\"%{GREEDYDATA:rest}"
      purpose        = "aws-audit-logs"
      log_type       = "cloudtrail"
    }
    syslog = {
      name           = "syslog-classifier"
      classification = "syslog"
      grok_pattern   = "%{SYSLOGTIMESTAMP:timestamp} %{IPORHOST:host} %{DATA:program}(?:\\[%{POSINT:pid}\\])?: %{GREEDYDATA:message}"
      purpose        = "system-logs"
      log_type       = "syslog"
    }
    mysql = {
      name           = "mysql-log-classifier"
      classification = "mysql-log"
      grok_pattern   = "%{TIMESTAMP_ISO8601:timestamp} %{INT:thread_id} \\[%{DATA:log_level}\\] %{GREEDYDATA:message}"
      purpose        = "database-logs"
      log_type       = "mysql"
    }
    elb_access = {
      name           = "elb-access-log-classifier"
      classification = "elb-access-log"
      grok_pattern   = "%{TIMESTAMP_ISO8601:timestamp} %{DATA:elb} %{IPORHOST:client_ip}:%{INT:client_port} %{IPORHOST:backend_ip}:%{INT:backend_port} %{NUMBER:request_processing_time} %{NUMBER:backend_processing_time} %{NUMBER:response_processing_time} %{INT:elb_status_code} %{INT:backend_status_code} %{INT:received_bytes} %{INT:sent_bytes} \\\"%{DATA:request}\\\" \\\"%{DATA:user_agent}\\\" %{DATA:ssl_cipher} %{DATA:ssl_protocol}"
      purpose        = "load-balancer-logs"
      log_type       = "elb"
    }
    custom_app = {
      name           = "custom-app-log-classifier"
      classification = "custom-app-log"
      grok_pattern   = "\\[%{TIMESTAMP_ISO8601:timestamp}\\] %{LOGLEVEL:level} %{DATA:component} - %{DATA:event_type}: %{GREEDYDATA:details}"
      purpose        = "custom-application-logs"
      log_type       = "custom"
    }
  }
}

# Create Grok classifiers using for_each
resource "aws_glue_classifier" "grok_classifiers" {
  for_each = local.grok_classifiers
  
  name = each.value.name
  
  grok_classifier {
    classification = each.value.classification
    grok_pattern   = each.value.grok_pattern
  }
  
  tags = merge(local.common_tags, {
    Purpose    = each.value.purpose
    DataFormat = "grok"
    LogType    = each.value.log_type
  })
}

# Custom patterns for advanced use cases
resource "aws_glue_classifier" "custom_patterns" {
  for_each = var.custom_grok_patterns
  
  name = each.value.name
  
  grok_classifier {
    classification = each.value.classification
    grok_pattern   = each.value.grok_pattern
    custom_patterns = each.value.custom_patterns
  }
  
  tags = merge(local.common_tags, {
    Purpose    = each.value.purpose
    DataFormat = "grok-custom"
    LogType    = each.value.log_type
  })
}
```

### variables.tf
```hcl
variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "create_grok_classifiers" {
  description = "Whether to create Grok classifiers"
  type        = bool
  default     = true
}

variable "custom_grok_patterns" {
  description = "Map of custom Grok classifiers with custom patterns"
  type = map(object({
    name            = string
    classification  = string
    grok_pattern    = string
    custom_patterns = string
    purpose         = string
    log_type        = string
  }))
  default = {}
  
  # Example:
  # custom_grok_patterns = {
  #   my_custom_log = {
  #     name           = "my-custom-log-classifier"
  #     classification = "my-custom-log"
  #     grok_pattern   = "%{MYPATTERN:field1} %{WORD:field2}"
  #     custom_patterns = "MYPATTERN [0-9]{4}-[0-9]{2}-[0-9]{2}"
  #     purpose        = "custom-logs"
  #     log_type       = "custom"
  #   }
  # }
}

variable "additional_tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "enable_detailed_monitoring" {
  description = "Enable detailed monitoring for classifiers"
  type        = bool
  default     = false
}
```

### outputs.tf
```hcl
output "grok_classifier_names" {
  description = "Names of created Grok classifiers"
  value       = [for classifier in aws_glue_classifier.grok_classifiers : classifier.name]
}

output "grok_classifier_details" {
  description = "Details of all Grok classifiers"
  value = {
    for k, classifier in aws_glue_classifier.grok_classifiers : k => {
      name           = classifier.name
      classification = classifier.grok_classifier[0].classification
      grok_pattern   = classifier.grok_classifier[0].grok_pattern
      log_type       = local.grok_classifiers[k].log_type
    }
  }
}

output "custom_grok_classifier_details" {
  description = "Details of custom Grok classifiers"
  value = {
    for k, classifier in aws_glue_classifier.custom_patterns : k => {
      name            = classifier.name
      classification  = classifier.grok_classifier[0].classification
      grok_pattern    = classifier.grok_classifier[0].grok_pattern
      custom_patterns = classifier.grok_classifier[0].custom_patterns
    }
  }
}

output "grok_classifier_arns" {
  description = "ARNs of created Grok classifiers"
  value       = [for classifier in aws_glue_classifier.grok_classifiers : classifier.id]
}
```

### terraform.tfvars.example
```hcl
aws_region  = "us-east-1"
environment = "prod"

create_grok_classifiers = true

# Custom Grok patterns with advanced parsing
custom_grok_patterns = {
  custom_api_log = {
    name           = "custom-api-log-classifier"
    classification = "custom-api-log"
    grok_pattern   = "%{CUSTOMTIMESTAMP:timestamp} %{LOGLEVEL:level} %{APIPATH:endpoint} - %{GREEDYDATA:message}"
    custom_patterns = "CUSTOMTIMESTAMP %{YEAR}-%{MONTHNUM}-%{MONTHDAY}T%{TIME}Z\nAPIPATH /api/v[0-9]+/[a-zA-Z0-9/_-]+"
    purpose        = "api-monitoring"
    log_type       = "api"
  }
  
  security_audit = {
    name           = "security-audit-classifier"
    classification = "security-audit"
    grok_pattern   = "%{SECURITYEVENT:event_type} %{TIMESTAMP_ISO8601:timestamp} %{IPORHOST:source_ip} %{GREEDYDATA:details}"
    custom_patterns = "SECURITYEVENT (LOGIN_SUCCESS|LOGIN_FAILED|PERMISSION_DENIED|SUSPICIOUS_ACTIVITY)"
    purpose        = "security-monitoring"
    log_type       = "security"
  }
}

additional_tags = {
  Owner       = "data-engineering-team"
  CostCenter  = "engineering"
  Compliance  = "sox"
}

enable_detailed_monitoring = true
```

## Common Grok Patterns Reference

### Built-in Patterns
```grok
# Date and Time
TIMESTAMP_ISO8601    2024-01-15T10:15:30.123Z
HTTPDATE            15/Jan/2024:10:15:30 +0000
SYSLOGTIMESTAMP     Jan 15 10:15:30

# Network
IPORHOST            192.168.1.100 or hostname.example.com
IP                  192.168.1.100
IPV4                192.168.1.100
IPV6                2001:0db8:85a3:0000:0000:8a2e:0370:7334

# Numbers
INT                 123
NUMBER              123.456
POSINT              123 (positive integer)

# Common Patterns
WORD                [a-zA-Z0-9_]+
DATA                [^,\s]+
GREEDYDATA          .* (matches everything)
LOGLEVEL            INFO|WARN|ERROR|DEBUG|TRACE
QUOTEDSTRING        "quoted string"

# HTTP
COMBINEDAPACHELOG   Complete Apache log entry
COMMONAPACHELOG     Basic Apache log entry
HTTPDATE            HTTP date format
URIPROTO            http|https|ftp
URIHOST             hostname part of URI
URIPATH             path part of URI
```

### Custom Pattern Examples
```grok
# Custom timestamp format
MYTIMESTAMP %{YEAR}/%{MONTHNUM}/%{MONTHDAY} %{TIME}

# Custom application patterns
ORDERID ORDER-[0-9]{4}-[0-9]{8}
USERID USER_[a-zA-Z0-9]{8}
SESSIONID SESS_[a-f0-9]{16}

# Custom log levels
MYLOGLEVEL (CRITICAL|HIGH|MEDIUM|LOW|INFO)

# Custom API patterns
APIVERSION v[0-9]+\.[0-9]+
ENDPOINT /api/%{APIVERSION}/[a-zA-Z0-9/_-]+

# Financial patterns
AMOUNT \$?[0-9]+\.[0-9]{2}
CURRENCY (USD|EUR|GBP|JPY|CAD)
CARDLAST4 [0-9]{4}

# Custom identifiers
TXNID TXN[0-9A-Z]{8}
ORDERREF ORD-[0-9]{4}-[A-Z0-9]{6}
```

## Python Code for Creating Grok Classifiers

```python
import boto3
import json

def create_grok_classifiers():
    glue_client = boto3.client('glue')
    
    classifiers = [
        {
            'Name': 'apache-access-log-classifier',
            'Classification': 'apache-access-log',
            'GrokPattern': '%{COMBINEDAPACHELOG}'
        },
        {
            'Name': 'nginx-access-log-classifier',
            'Classification': 'nginx-access-log',
            'GrokPattern': '%{IPORHOST:remote_addr} - %{DATA:remote_user} \\[%{HTTPDATE:time_local}\\] \"%{WORD:request_method} %{DATA:request_uri} HTTP/%{NUMBER:http_version}\" %{INT:status} %{INT:body_bytes_sent} \"%{DATA:http_referer}\" \"%{DATA:http_user_agent}\"'
        },
        {
            'Name': 'spring-boot-log-classifier',
            'Classification': 'spring-boot-log',
            'GrokPattern': '%{TIMESTAMP_ISO8601:timestamp} %{LOGLEVEL:level} %{INT:pid} --- \\[%{DATA:thread}\\] %{DATA:logger} : %{GREEDYDATA:message}'
        },
        {
            'Name': 'syslog-classifier',
            'Classification': 'syslog',
            'GrokPattern': '%{SYSLOGTIMESTAMP:timestamp} %{IPORHOST:host} %{DATA:program}(?:\\[%{POSINT:pid}\\])?: %{GREEDYDATA:message}'
        },
        {
            'Name': 'mysql-log-classifier',
            'Classification': 'mysql-log',
            'GrokPattern': '%{TIMESTAMP_ISO8601:timestamp} %{INT:thread_id} \\[%{DATA:log_level}\\] %{GREEDYDATA:message}'
        }
    ]
    
    for classifier_config in classifiers:
        try:
            response = glue_client.create_classifier(
                GrokClassifier=classifier_config
            )
            print(f"Created Grok classifier: {classifier_config['Name']}")
        except Exception as e:
            print(f"Error creating {classifier_config['Name']}: {str(e)}")

def create_custom_grok_classifier():
    """Example of creating a classifier with custom patterns"""
    glue_client = boto3.client('glue')
    
    custom_patterns = """
ORDERID ORDER-[0-9]{4}-[0-9]{8}
USERID USER_[a-zA-Z0-9]{8}
TXNID TXN[0-9A-Z]{8}
CUSTOMLEVEL (BUSINESS|TECHNICAL|SECURITY)
"""
    
    classifier_config = {
        'Name': 'custom-business-log-classifier',
        'Classification': 'business-log',
        'GrokPattern': '%{TIMESTAMP_ISO8601:timestamp} %{CUSTOMLEVEL:level} %{USERID:user_id} %{ORDERID:order_id} %{TXNID:transaction_id} %{GREEDYDATA:message}',
        'CustomPatterns': custom_patterns
    }
    
    try:
        response = glue_client.create_classifier(
            GrokClassifier=classifier_config
        )
        print(f"Created custom Grok classifier: {classifier_config['Name']}")
        return response
    except Exception as e:
        print(f"Error creating custom classifier: {str(e)}")
        return None

# Helper functions
def list_grok_classifiers():
    """List all Grok classifiers"""
    glue_client = boto3.client('glue')
    try:
        response = glue_client.get_classifiers()
        grok_classifiers = [c for c in response['Classifiers'] if 'GrokClassifier' in c]
        return grok_classifiers
    except Exception as e:
        print(f"Error listing classifiers: {str(e)}")
        return []

def test_grok_pattern(pattern, sample_log):
    """Test a Grok pattern against sample log data"""
    # This would require pygrok or similar library for local testing
    print(f"Testing pattern: {pattern}")
    print(f"Sample log: {sample_log}")
    # Implementation would depend on chosen Grok library

def delete_grok_classifier(classifier_name):
    """Delete a Grok classifier"""
    glue_client = boto3.client('glue')
    try:
        response = glue_client.delete_classifier(Name=classifier_name)
        print(f"Deleted classifier: {classifier_name}")
        return response
    except Exception as e:
        print(f"Error deleting classifier: {str(e)}")
        return None

if __name__ == "__main__":
    # Create standard classifiers
    create_grok_classifiers()
    
    # Create custom classifier
    create_custom_grok_classifier()
    
    # List all Grok classifiers
    classifiers = list_grok_classifiers()
    print(f"\nFound {len(classifiers)} Grok classifiers")
    for classifier in classifiers:
        grok_info = classifier.get('GrokClassifier', {})
        print(f"- {grok_info.get('Name', 'Unknown')}: {grok_info.get('Classification', 'Unknown')}")
```

## Advanced Grok Pattern Testing

### Local Testing Setup
```bash
# Install pygrok for local pattern testing
pip install pygrok

# Test patterns locally before deploying
python test_grok_patterns.py
```

### Pattern Testing Script
```python
from pygrok import Grok
import json

def test_patterns():
    # Test Apache log pattern
    apache_pattern = '%{COMBINEDAPACHELOG}'
    apache_log = '192.168.1.100 - - [15/Jan/2024:10:15:30 +0000] "GET /products HTTP/1.1" 200 4512 "https://google.com" "Mozilla/5.0"'
    
    grok = Grok(apache_pattern)
    result = grok.match(apache_log)
    print("Apache Log Parsing:")
    print(json.dumps(result, indent=2))
    
    # Test custom pattern
    custom_pattern = '%{TIMESTAMP_ISO8601:timestamp} %{LOGLEVEL:level} %{DATA:component} - %{GREEDYDATA:message}'
    custom_log = '[2024-01-15T10:15:30.123Z] INFO PaymentProcessor - Payment processed successfully'
    
    grok = Grok(custom_pattern)
    result = grok.match(custom_log)
    print("\nCustom Log Parsing:")
    print(json.dumps(result, indent=2))

if __name__ == "__main__":
    test_patterns()
```

## Deployment Commands

```bash
# Initialize and deploy
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"

# Validate configuration
terraform validate
terraform fmt -recursive

# Test specific classifiers
aws glue get-classifier --name apache-access-log-classifier
aws glue start-crawler --name my-log-crawler
```

This comprehensive Grok classifier guide provides production-ready configurations for parsing various log formats commonly found in enterprise environments. The Terraform modules are designed for scalability and maintainability across different environments.
