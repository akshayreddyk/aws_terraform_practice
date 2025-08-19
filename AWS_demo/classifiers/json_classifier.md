# JSON Pattern Examples with Sample Data

This guide provides comprehensive examples of different JSONPath patterns used in AWS Glue JSON classifiers, along with realistic sample data for each pattern.

## 1. JSONPath: `"$"` (Single JSON object per line - JSON Lines)

**Use case:** Log files, streaming data, one record per line

**File: users.jsonl**
```json
{"id": 1, "name": "John Doe", "email": "john@example.com", "age": 30, "city": "New York"}
{"id": 2, "name": "Jane Smith", "email": "jane@example.com", "age": 25, "city": "Los Angeles"}
{"id": 3, "name": "Bob Johnson", "email": "bob@example.com", "age": 35, "city": "Chicago"}
```

*Each line is a complete JSON object. Glue will treat each line as a separate record.*

## 2. JSONPath: `"$[*]"` (Root-level array)

**Use case:** API responses, data exports as arrays

**File: users_array.json**
```json
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com",
    "age": 30,
    "city": "New York",
    "preferences": {
      "newsletter": true,
      "notifications": false
    }
  },
  {
    "id": 2,
    "name": "Jane Smith", 
    "email": "jane@example.com",
    "age": 25,
    "city": "Los Angeles",
    "preferences": {
      "newsletter": false,
      "notifications": true
    }
  },
  {
    "id": 3,
    "name": "Bob Johnson",
    "email": "bob@example.com", 
    "age": 35,
    "city": "Chicago",
    "preferences": {
      "newsletter": true,
      "notifications": true
    }
  }
]
```

## 3. JSONPath: `"$.data[*]"` (Array within a 'data' field)

**Use case:** API responses with metadata wrapper

**File: api_response.json**
```json
{
  "status": "success",
  "timestamp": "2024-01-15T10:30:00Z",
  "total_records": 3,
  "page": 1,
  "data": [
    {
      "user_id": 101,
      "username": "alice_wonder",
      "profile": {
        "first_name": "Alice",
        "last_name": "Wonder",
        "department": "Engineering"
      },
      "last_login": "2024-01-14T15:22:33Z"
    },
    {
      "user_id": 102,
      "username": "charlie_brown",
      "profile": {
        "first_name": "Charlie", 
        "last_name": "Brown",
        "department": "Marketing"
      },
      "last_login": "2024-01-13T09:15:22Z"
    },
    {
      "user_id": 103,
      "username": "diana_prince",
      "profile": {
        "first_name": "Diana",
        "last_name": "Prince", 
        "department": "Sales"
      },
      "last_login": "2024-01-15T08:45:11Z"
    }
  ]
}
```

## 4. JSONPath: `"$.records[*]"` (Records array)

**Use case:** Database exports, structured data with record wrapper

**File: database_export.json**
```json
{
  "export_info": {
    "database": "customer_db",
    "table": "orders",
    "export_date": "2024-01-15",
    "record_count": 4
  },
  "records": [
    {
      "order_id": "ORD-001",
      "customer_id": 501,
      "product": "Laptop",
      "quantity": 1,
      "price": 1299.99,
      "order_date": "2024-01-10",
      "shipping_address": {
        "street": "123 Main St",
        "city": "Boston",
        "state": "MA",
        "zip": "02101"
      }
    },
    {
      "order_id": "ORD-002", 
      "customer_id": 502,
      "product": "Smartphone",
      "quantity": 2,
      "price": 899.99,
      "order_date": "2024-01-11",
      "shipping_address": {
        "street": "456 Oak Ave",
        "city": "Seattle", 
        "state": "WA",
        "zip": "98101"
      }
    },
    {
      "order_id": "ORD-003",
      "customer_id": 503, 
      "product": "Tablet",
      "quantity": 1,
      "price": 499.99,
      "order_date": "2024-01-12",
      "shipping_address": {
        "street": "789 Pine Rd",
        "city": "Austin",
        "state": "TX", 
        "zip": "73301"
      }
    },
    {
      "order_id": "ORD-004",
      "customer_id": 501,
      "product": "Headphones", 
      "quantity": 1,
      "price": 199.99,
      "order_date": "2024-01-13",
      "shipping_address": {
        "street": "123 Main St",
        "city": "Boston",
        "state": "MA",
        "zip": "02101"
      }
    }
  ]
}
```

## 5. JSONPath: `"$.results[*].items[*]"` (Nested arrays)

**Use case:** Complex API responses with nested collections

**File: nested_data.json**
```json
{
  "query": "electronics",
  "search_time": "2024-01-15T14:20:30Z",
  "results": [
    {
      "category": "Laptops",
      "total_count": 2,
      "items": [
        {
          "id": "L001",
          "name": "Gaming Laptop Pro",
          "brand": "TechCorp",
          "price": 1899.99,
          "specs": {
            "ram": "16GB",
            "storage": "1TB SSD",
            "processor": "Intel i7"
          }
        },
        {
          "id": "L002", 
          "name": "Business Laptop",
          "brand": "OfficeMax",
          "price": 1299.99,
          "specs": {
            "ram": "8GB",
            "storage": "512GB SSD", 
            "processor": "Intel i5"
          }
        }
      ]
    },
    {
      "category": "Phones",
      "total_count": 2,
      "items": [
        {
          "id": "P001",
          "name": "Smartphone X",
          "brand": "PhoneCorp", 
          "price": 799.99,
          "specs": {
            "storage": "128GB",
            "camera": "48MP",
            "battery": "4000mAh"
          }
        },
        {
          "id": "P002",
          "name": "Budget Phone",
          "brand": "ValueTech",
          "price": 299.99,
          "specs": {
            "storage": "64GB",
            "camera": "12MP", 
            "battery": "3000mAh"
          }
        }
      ]
    }
  ]
}
```

## 6. JSONPath: `"$.logs[*]"` (Application logs)

**Use case:** Application logging, event tracking

**File: application_logs.json**
```json
{
  "application": "web-server",
  "server": "prod-web-01",
  "log_date": "2024-01-15",
  "logs": [
    {
      "timestamp": "2024-01-15T10:15:30.123Z",
      "level": "INFO",
      "message": "User login successful",
      "user_id": 12345,
      "ip_address": "192.168.1.100",
      "user_agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)",
      "session_id": "sess_abc123",
      "response_time_ms": 45
    },
    {
      "timestamp": "2024-01-15T10:16:45.456Z", 
      "level": "WARN",
      "message": "High memory usage detected",
      "memory_usage_percent": 85,
      "available_memory_mb": 512,
      "process_id": 8901
    },
    {
      "timestamp": "2024-01-15T10:17:22.789Z",
      "level": "ERROR", 
      "message": "Database connection timeout",
      "database": "user_db",
      "timeout_seconds": 30,
      "retry_count": 3,
      "error_code": "DB_TIMEOUT_001"
    },
    {
      "timestamp": "2024-01-15T10:18:10.012Z",
      "level": "INFO",
      "message": "Database connection restored", 
      "database": "user_db",
      "connection_time_ms": 150
    }
  ]
}
```

## 7. JSONPath: `"$.events[*]"` (Event streaming data)

**Use case:** Event-driven architectures, analytics

**File: events.json**
```json
{
  "stream_name": "user_events",
  "partition_key": "user_activity", 
  "sequence_number": 12345,
  "events": [
    {
      "event_id": "evt_001",
      "event_type": "page_view",
      "timestamp": "2024-01-15T14:30:00Z",
      "user_id": "user_789",
      "properties": {
        "page_url": "/products/laptop-pro",
        "referrer": "https://google.com",
        "session_duration_seconds": 120,
        "device_type": "desktop"
      }
    },
    {
      "event_id": "evt_002",
      "event_type": "add_to_cart", 
      "timestamp": "2024-01-15T14:32:15Z",
      "user_id": "user_789",
      "properties": {
        "product_id": "L001",
        "product_name": "Gaming Laptop Pro",
        "price": 1899.99,
        "quantity": 1,
        "cart_total": 1899.99
      }
    },
    {
      "event_id": "evt_003",
      "event_type": "purchase",
      "timestamp": "2024-01-15T14:35:45Z",
      "user_id": "user_789", 
      "properties": {
        "order_id": "ORD-005",
        "total_amount": 1899.99,
        "payment_method": "credit_card",
        "items": [
          {
            "product_id": "L001",
            "quantity": 1,
            "price": 1899.99
          }
        ]
      }
    }
  ]
}
```

## Pattern Summary

| JSONPath | Use Case | Description |
|----------|----------|-------------|
| `"$"` | JSON Lines | One object per line, perfect for log files |
| `"$[*]"` | Root Array | Simple API responses, data exports as arrays |
| `"$.data[*]"` | Wrapped Array | API responses with metadata wrapper |
| `"$.records[*]"` | Database Exports | Structured data with record wrapper |
| `"$.results[*].items[*]"` | Nested Arrays | Complex API responses with nested collections |
| `"$.logs[*]"` | Application Logs | Structured logging with metadata |
| `"$.events[*]"` | Event Streaming | Analytics and event tracking data |

## Choosing the Right Pattern

- **Use `"$"`** for line-delimited JSON files (JSONL format)
- **Use `"$[*]"`** for simple arrays at the root level
- **Use `"$.fieldname[*]"`** when your array is nested within a specific field
- **Use deeper paths** like `"$.results[*].items[*]"` for complex nested structures

## Creating Glue Classifiers

Here's the Terraform file to create classifiers for json patterns:

```terraform
# JSON Classifiers
locals {
  json_classifiers = {
    simple = {
      name       = "simple-json-classifier"
      json_path  = "$[*]"
      classification = "json"
    }
    nested = {
      name       = "nested-json-classifier"
      json_path  = "$.data[*]"
      classification = "nested-json"
    }
    logs = {
      name       = "json-logs-classifier"
      json_path  = "$.logs[*]"
      classification = "json-logs"
    }
    events = {
      name       = "json-events-classifier"
      json_path  = "$.events[*]"
      classification = "json-events"
    }
  }
}

resource "aws_glue_classifier" "json_classifiers" {
  for_each = var.create_json_classifiers ? local.json_classifiers : {}
  
  name = each.value.name
  
  json_classifier {
    json_path = each.value.json_path
  }
  
  tags = merge(local.common_tags, {
    DataFormat = "json"
    JsonPath   = each.value.json_path
  })
}
```

Each example includes realistic data structures you'd encounter in real applications. Choose the JSONPath pattern that matches your data structure for optimal Glue catalog creation.