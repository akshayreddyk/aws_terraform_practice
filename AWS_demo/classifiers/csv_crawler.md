# AWS Glue CSV Classifier Examples

This guide provides comprehensive examples of different CSV formats and their corresponding AWS Glue CSV classifier configurations, along with realistic sample data for each scenario.

## 1. Standard CSV with Header Row

**Use case:** Most common CSV format with comma-separated values and header row

**Configuration:**
```python
{
    'Name': 'standard-csv-classifier',
    'Delimiter': ',',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['id', 'name', 'email', 'age', 'city', 'salary'],
    'AllowSingleColumn': False
}
```

**File: employees.csv**
```csv
id,name,email,age,city,salary
1,"John Doe",john@example.com,30,New York,75000
2,"Jane Smith",jane@example.com,25,Los Angeles,68000
3,"Bob Johnson",bob@example.com,35,Chicago,82000
4,"Alice Wonder",alice@example.com,28,"San Francisco",95000
5,"Charlie Brown",charlie@example.com,42,Boston,71000
```

## 2. CSV without Header Row

**Use case:** Legacy systems, data exports without column names

**Configuration:**
```python
{
    'Name': 'no-header-csv-classifier',
    'Delimiter': ',',
    'QuoteSymbol': '"',
    'ContainsHeader': 'ABSENT',
    'Header': ['employee_id', 'full_name', 'email_address', 'age_years', 'location', 'annual_salary'],
    'AllowSingleColumn': False
}
```

**File: employees_no_header.csv**
```csv
101,"Michael Scott",michael@dundermifflin.com,45,Scranton,65000
102,"Pam Beesly",pam@dundermifflin.com,29,Scranton,42000
103,"Jim Halpert",jim@dundermifflin.com,32,Scranton,58000
104,"Dwight Schrute",dwight@dundermifflin.com,38,Scranton,55000
105,"Angela Martin",angela@dundermifflin.com,35,Scranton,48000
```

## 3. Pipe-Delimited CSV

**Use case:** Data contains commas, alternative delimiter needed

**Configuration:**
```python
{
    'Name': 'pipe-delimited-classifier',
    'Delimiter': '|',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['product_id', 'product_name', 'description', 'category', 'price', 'stock_quantity'],
    'AllowSingleColumn': False
}
```

**File: products.csv**
```csv
product_id|product_name|description|category|price|stock_quantity
P001|"Gaming Laptop Pro"|"High-performance laptop with RTX 4080, 32GB RAM"|Electronics|1899.99|25
P002|"Office Chair, Ergonomic"|"Comfortable chair with lumbar support, adjustable height"|Furniture|299.99|150
P003|"Coffee Maker, Premium"|"Automatic drip coffee maker, 12-cup capacity"|Appliances|89.99|75
P004|"Book: Data Science Guide"|"Comprehensive guide to data science, analytics, and ML"|Books|45.99|200
P005|"Wireless Mouse, Bluetooth"|"Ergonomic wireless mouse with precision tracking"|Electronics|29.99|300
```

## 4. Tab-Delimited CSV

**Use case:** Excel exports, data analysis files

**Configuration:**
```python
{
    'Name': 'tab-delimited-classifier',
    'Delimiter': '\t',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['order_id', 'customer_name', 'order_date', 'product', 'quantity', 'unit_price', 'total_amount'],
    'AllowSingleColumn': False
}
```

**File: orders.tsv**
```csv
order_id	customer_name	order_date	product	quantity	unit_price	total_amount
ORD-2024-001	"Sarah Wilson"	2024-01-15	"MacBook Pro 16"	1	2499.00	2499.00
ORD-2024-002	"David Chen"	2024-01-16	"iPhone 15 Pro"	2	999.00	1998.00
ORD-2024-003	"Maria Garcia"	2024-01-17	"iPad Air"	1	599.00	599.00
ORD-2024-004	"Robert Taylor"	2024-01-18	"Apple Watch"	3	299.00	897.00
ORD-2024-005	"Lisa Anderson"	2024-01-19	"AirPods Pro"	1	249.00	249.00
```

## 5. CSV with Custom Quote Character

**Use case:** Data contains double quotes, alternative quote character needed

**Configuration:**
```python
{
    'Name': 'single-quote-csv-classifier',
    'Delimiter': ',',
    'QuoteSymbol': "'",
    'ContainsHeader': 'PRESENT',
    'Header': ['review_id', 'customer_name', 'product', 'rating', 'comment', 'review_date'],
    'AllowSingleColumn': False
}
```

**File: reviews.csv**
```csv
review_id,customer_name,product,rating,comment,review_date
R001,'Tom Johnson','Gaming Headset',5,'Great sound quality! The "bass boost" feature is amazing.',2024-01-10
R002,'Emma Davis','Bluetooth Speaker',4,'Good speaker, but the "waterproof" claim needs verification.',2024-01-11
R003,'Alex Rodriguez','Fitness Tracker',3,'Decent device. The "sleep tracking" could be more accurate.',2024-01-12
R004,'Sophie Brown','Smart Watch',5,'Love it! The "heart rate monitor" is very precise.',2024-01-13
R005,'Mark Wilson','Wireless Earbuds',2,'Poor quality. The "noise cancellation" barely works.',2024-01-14
```

## 6. CSV with Semicolon Delimiter (European Format)

**Use case:** European locale data, Excel exports from European systems

**Configuration:**
```python
{
    'Name': 'semicolon-csv-classifier',
    'Delimiter': ';',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['transaction_id', 'date', 'amount', 'currency', 'description', 'account'],
    'AllowSingleColumn': False
}
```

**File: transactions.csv**
```csv
transaction_id;date;amount;currency;description;account
TXN001;2024-01-15;"1.250,50";EUR;"Grocery shopping at SuperMarkt";"DE89370400440532013000"
TXN002;2024-01-16;"75,00";EUR;"Gas station fuel";"DE89370400440532013000"
TXN003;2024-01-17;"2.500,00";EUR;"Monthly salary deposit";"DE89370400440532013000"
TXN004;2024-01-18;"45,75";EUR;"Online book purchase";"DE89370400440532013000"
TXN005;2024-01-19;"125,30";EUR;"Restaurant dinner";"DE89370400440532013000"
```

## 7. CSV with Single Column Data

**Use case:** Simple lists, IDs, or single-value datasets

**Configuration:**
```python
{
    'Name': 'single-column-classifier',
    'Delimiter': ',',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['email_address'],
    'AllowSingleColumn': True
}
```

**File: email_list.csv**
```csv
email_address
john.doe@company.com
jane.smith@enterprise.org
bob.johnson@startup.io
alice.wonder@corporation.net
charlie.brown@business.co
sarah.wilson@organization.com
david.chen@firm.biz
maria.garcia@agency.pro
```

## 8. CSV with Mixed Data Types and Special Characters

**Use case:** Complex datasets with varied data types, international characters

**Configuration:**
```python
{
    'Name': 'complex-csv-classifier',
    'Delimiter': ',',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['user_id', 'username', 'full_name', 'registration_date', 'is_active', 'last_login', 'preferences'],
    'AllowSingleColumn': False
}
```

**File: users_complex.csv**
```csv
user_id,username,full_name,registration_date,is_active,last_login,preferences
1001,johndoe,"João Silva Müller",2023-06-15T10:30:00Z,true,2024-01-15T14:22:33Z,"{""theme"":""dark"",""notifications"":true}"
1002,janesmith,"Jane O'Connor",2023-07-22T09:15:00Z,true,2024-01-14T11:45:12Z,"{""theme"":""light"",""notifications"":false}"
1003,bobj,"Bob Johnson-Smith",2023-08-10T16:45:00Z,false,2023-12-20T08:30:45Z,"{""theme"":""auto"",""notifications"":true}"
1004,alice_w,"Alice Ñoël García",2023-09-05T13:20:00Z,true,2024-01-16T16:18:22Z,"{""theme"":""dark"",""notifications"":true}"
1005,charlie123,"Charlie Brown, Jr.",2023-10-12T11:00:00Z,true,2024-01-13T09:55:11Z,"{""theme"":""light"",""notifications"":false}"
```

## 9. CSV with Embedded Newlines in Fields

**Use case:** Data with multi-line text fields, descriptions, addresses

**Configuration:**
```python
{
    'Name': 'multiline-csv-classifier',
    'Delimiter': ',',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['property_id', 'address', 'description', 'price', 'bedrooms', 'bathrooms'],
    'AllowSingleColumn': False
}
```

**File: real_estate.csv**
```csv
property_id,address,description,price,bedrooms,bathrooms
PROP001,"123 Main Street
Boston, MA 02101","Beautiful Victorian home with
original hardwood floors
and modern updates",750000,3,2
PROP002,"456 Oak Avenue
Seattle, WA 98101","Contemporary condo with
stunning city views
and premium finishes",620000,2,2
PROP003,"789 Pine Road
Austin, TX 73301","Spacious ranch home with
large backyard perfect for
entertaining and relaxation",485000,4,3
```

## 10. Log File in CSV Format

**Use case:** Application logs, system monitoring data in CSV format

**Configuration:**
```python
{
    'Name': 'log-csv-classifier',
    'Delimiter': ',',
    'QuoteSymbol': '"',
    'ContainsHeader': 'PRESENT',
    'Header': ['timestamp', 'level', 'service', 'message', 'user_id', 'ip_address', 'response_time'],
    'AllowSingleColumn': False
}
```

**File: application_logs.csv**
```csv
timestamp,level,service,message,user_id,ip_address,response_time
2024-01-15T10:15:30.123Z,INFO,auth-service,"User login successful",12345,"192.168.1.100",45
2024-01-15T10:16:45.456Z,WARN,api-gateway,"High response time detected",null,"10.0.0.1",1200
2024-01-15T10:17:22.789Z,ERROR,database-service,"Connection timeout occurred",67890,"10.0.1.15",30000
2024-01-15T10:18:10.012Z,INFO,auth-service,"User logout completed",12345,"192.168.1.100",25
2024-01-15T10:19:33.567Z,DEBUG,cache-service,"Cache miss for key: user_session_12345",12345,"10.0.2.20",5
```

## Terraform file to Create CSV Classifiers

Here's the complete terraform file to create all these CSV classifiers:

```terraform
# CSV Classifiers
locals {
  csv_classifiers = {
    standard = {
      name             = "standard-csv-classifier"
      delimiter        = ","
      quote_symbol     = "\""
      contains_header  = "PRESENT"
      allow_single_column = false
      headers          = ["id", "name", "email", "age", "city", "salary"]
    }
    pipe_delimited = {
      name             = "pipe-delimited-classifier"
      delimiter        = "|"
      quote_symbol     = "\""
      contains_header  = "PRESENT"
      allow_single_column = false
      headers          = ["product_id", "product_name", "description", "category", "price", "stock_quantity"]
    }
    tab_delimited = {
      name             = "tab-delimited-classifier"
      delimiter        = "\t"
      quote_symbol     = "\""
      contains_header  = "PRESENT"
      allow_single_column = false
      headers          = ["order_id", "customer_name", "order_date", "product", "quantity", "unit_price", "total_amount"]
    }
    semicolon = {
      name             = "semicolon-csv-classifier"
      delimiter        = ";"
      quote_symbol     = "\""
      contains_header  = "PRESENT"
      allow_single_column = false
      headers          = ["transaction_id", "date", "amount", "currency", "description", "account"]
    }
  }
}

resource "aws_glue_classifier" "csv_classifiers" {
  for_each = var.create_csv_classifiers ? local.csv_classifiers : {}
  
  name = each.value.name
  
  csv_classifier {
    delimiter              = each.value.delimiter
    quote_symbol          = each.value.quote_symbol
    contains_header       = each.value.contains_header
    allow_single_column   = each.value.allow_single_column
    header                = each.value.headers
  }
  
  tags = merge(local.common_tags, {
    DataFormat = "csv"
    Delimiter  = each.value.delimiter
  })
}
```

## Configuration Parameter Reference

| Parameter | Description | Options |
|-----------|-------------|---------|
| `Name` | Unique identifier for the classifier | String |
| `Delimiter` | Character that separates fields | `,`, `\|`, `\t`, `;`, etc. |
| `QuoteSymbol` | Character used to quote fields | `"`, `'` |
| `ContainsHeader` | Whether first row contains column names | `PRESENT`, `ABSENT`, `UNKNOWN` |
| `Header` | List of column names (required if no header) | List of strings |
| `AllowSingleColumn` | Allow files with only one column | `True`, `False` |
| `DisableValueTrimming` | Don't trim whitespace from values | `True`, `False` (optional) |

## Best Practices

1. **Always specify headers** - Even if your CSV has headers, specifying them ensures consistency
2. **Test with sample data** - Validate your classifier with a small sample before processing large datasets
3. **Handle special characters** - Consider international characters and escape sequences
4. **Choose appropriate delimiters** - Use delimiters that don't appear in your data
5. **Quote character selection** - Ensure your quote character doesn't conflict with data content
6. **Single column handling** - Set `AllowSingleColumn: True` for simple lists
7. **Data type inference** - Glue will infer data types, but you can override in your crawlers

## Common Issues and Solutions

- **Fields with commas**: Use pipe `|` or tab `\t` delimiter
- **Fields with quotes**: Use single quotes `'` as quote symbol
- **European number formats**: Use semicolon `;` delimiter
- **Multi-line fields**: Ensure proper quoting and test thoroughly
- **Mixed encodings**: Specify encoding in your crawler configuration
- **Large files**: Consider partitioning for better performance

This comprehensive guide covers the most common CSV scenarios you'll encounter when working with AWS Glue classifiers.