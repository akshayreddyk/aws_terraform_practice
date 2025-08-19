# AWS Glue XML Classifier Examples

This guide provides comprehensive examples of different XML formats and their corresponding AWS Glue XML classifier configurations, along with realistic sample data for each scenario.

## 1. Simple XML with Root Element Records

**Use case:** Basic XML exports, simple data structures

**Configuration:**
```python
{
    'Name': 'simple-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'employee'
}
```

**File: employees.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<employees>
    <employee>
        <id>1</id>
        <name>John Doe</name>
        <email>john@example.com</email>
        <age>30</age>
        <department>Engineering</department>
        <salary>75000</salary>
    </employee>
    <employee>
        <id>2</id>
        <name>Jane Smith</name>
        <email>jane@example.com</email>
        <age>25</age>
        <department>Marketing</department>
        <salary>68000</salary>
    </employee>
    <employee>
        <id>3</id>
        <name>Bob Johnson</name>
        <email>bob@example.com</email>
        <age>35</age>
        <department>Sales</department>
        <salary>82000</salary>
    </employee>
</employees>
```

## 2. XML with Nested Elements

**Use case:** Complex data structures with nested information

**Configuration:**
```python
{
    'Name': 'nested-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'order'
}
```

**File: orders.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<orders>
    <order>
        <order_id>ORD-001</order_id>
        <order_date>2024-01-15</order_date>
        <customer>
            <customer_id>CUST-501</customer_id>
            <name>Alice Cooper</name>
            <email>alice@example.com</email>
            <phone>+1-555-0123</phone>
        </customer>
        <shipping_address>
            <street>123 Main Street</street>
            <city>Boston</city>
            <state>MA</state>
            <zip>02101</zip>
            <country>USA</country>
        </shipping_address>
        <items>
            <item>
                <product_id>PROD-001</product_id>
                <name>Gaming Laptop</name>
                <quantity>1</quantity>
                <unit_price>1299.99</unit_price>
                <total_price>1299.99</total_price>
            </item>
            <item>
                <product_id>PROD-002</product_id>
                <name>Wireless Mouse</name>
                <quantity>2</quantity>
                <unit_price>29.99</unit_price>
                <total_price>59.98</total_price>
            </item>
        </items>
        <payment>
            <method>credit_card</method>
            <card_type>visa</card_type>
            <last_four>1234</last_four>
            <amount>1359.97</amount>
        </payment>
        <status>shipped</status>
    </order>
    <order>
        <order_id>ORD-002</order_id>
        <order_date>2024-01-16</order_date>
        <customer>
            <customer_id>CUST-502</customer_id>
            <name>David Chen</name>
            <email>david@example.com</email>
            <phone>+1-555-0456</phone>
        </customer>
        <shipping_address>
            <street>456 Oak Avenue</street>
            <city>Seattle</city>
            <state>WA</state>
            <zip>98101</zip>
            <country>USA</country>
        </shipping_address>
        <items>
            <item>
                <product_id>PROD-003</product_id>
                <name>Smartphone Pro</name>
                <quantity>1</quantity>
                <unit_price>999.99</unit_price>
                <total_price>999.99</total_price>
            </item>
        </items>
        <payment>
            <method>paypal</method>
            <paypal_email>david.payment@example.com</paypal_email>
            <amount>999.99</amount>
        </payment>
        <status>processing</status>
    </order>
</orders>
```

## 3. XML with Attributes

**Use case:** XML data with attributes containing metadata

**Configuration:**
```python
{
    'Name': 'xml-attributes-classifier',
    'Classification': 'xml',
    'RowTag': 'product'
}
```

**File: products_with_attributes.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<catalog xmlns:product="http://example.com/products" version="2.1" updated="2024-01-15">
    <product id="P001" category="electronics" featured="true" status="active">
        <name>Gaming Laptop Pro</name>
        <brand>TechCorp</brand>
        <price currency="USD" tax_inclusive="false">1899.99</price>
        <specifications>
            <spec name="processor" type="cpu">Intel Core i7-12700H</spec>
            <spec name="memory" type="ram" capacity="32GB">DDR4-3200</spec>
            <spec name="storage" type="ssd" capacity="1TB">NVMe PCIe 4.0</spec>
            <spec name="graphics" type="gpu">NVIDIA RTX 4070</spec>
        </specifications>
        <availability in_stock="true" quantity="15" warehouse="WH-001"/>
        <reviews count="127" average_rating="4.8"/>
        <tags>
            <tag priority="high">gaming</tag>
            <tag priority="medium">laptop</tag>
            <tag priority="low">portable</tag>
        </tags>
    </product>
    <product id="P002" category="electronics" featured="false" status="active">
        <name>Business Ultrabook</name>
        <brand>ProTech</brand>
        <price currency="USD" tax_inclusive="false">1299.99</price>
        <specifications>
            <spec name="processor" type="cpu">Intel Core i5-12500U</spec>
            <spec name="memory" type="ram" capacity="16GB">DDR4-3200</spec>
            <spec name="storage" type="ssd" capacity="512GB">NVMe PCIe 3.0</spec>
            <spec name="graphics" type="integrated">Intel Iris Xe</spec>
        </specifications>
        <availability in_stock="true" quantity="8" warehouse="WH-002"/>
        <reviews count="89" average_rating="4.6"/>
        <tags>
            <tag priority="high">business</tag>
            <tag priority="high">ultrabook</tag>
            <tag priority="medium">lightweight</tag>
        </tags>
    </product>
</catalog>
```

## 4. XML Log Files

**Use case:** Application logs, system events in XML format

**Configuration:**
```python
{
    'Name': 'xml-log-classifier',
    'Classification': 'xml',
    'RowTag': 'log_entry'
}
```

**File: application_logs.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<application_logs server="web-server-01" application="e-commerce-api" log_date="2024-01-15">
    <log_entry>
        <timestamp>2024-01-15T10:15:30.123Z</timestamp>
        <level>INFO</level>
        <logger>com.example.auth.AuthService</logger>
        <message>User authentication successful</message>
        <context>
            <user_id>12345</user_id>
            <session_id>sess_abc123def456</session_id>
            <ip_address>192.168.1.100</ip_address>
            <user_agent>Mozilla/5.0 (Windows NT 10.0; Win64; x64)</user_agent>
        </context>
        <metrics>
            <response_time_ms>45</response_time_ms>
            <memory_usage_mb>256</memory_usage_mb>
        </metrics>
    </log_entry>
    <log_entry>
        <timestamp>2024-01-15T10:16:45.456Z</timestamp>
        <level>WARN</level>
        <logger>com.example.api.RateLimitFilter</logger>
        <message>Rate limit approaching for user</message>
        <context>
            <user_id>12345</user_id>
            <endpoint>/api/v1/products</endpoint>
            <requests_count>95</requests_count>
            <limit>100</limit>
        </context>
        <metrics>
            <response_time_ms>12</response_time_ms>
            <memory_usage_mb>278</memory_usage_mb>
        </metrics>
    </log_entry>
    <log_entry>
        <timestamp>2024-01-15T10:17:22.789Z</timestamp>
        <level>ERROR</level>
        <logger>com.example.db.ConnectionManager</logger>
        <message>Database connection timeout</message>
        <context>
            <connection_pool>primary</connection_pool>
            <database_host>db-primary.example.com</database_host>
            <timeout_seconds>30</timeout_seconds>
            <retry_count>3</retry_count>
        </context>
        <exception>
            <class>java.sql.SQLException</class>
            <message>Connection timed out after 30 seconds</message>
            <stack_trace>java.sql.SQLException: Connection timed out
                at com.mysql.cj.jdbc.ConnectionImpl.connectOneTryOnly(ConnectionImpl.java:956)
                at com.example.db.ConnectionManager.getConnection(ConnectionManager.java:45)
            </stack_trace>
        </exception>
        <metrics>
            <response_time_ms>30000</response_time_ms>
            <memory_usage_mb>312</memory_usage_mb>
        </metrics>
    </log_entry>
</application_logs>
```

## 5. Financial/Banking XML

**Use case:** Financial transactions, banking data, payment processing

**Configuration:**
```python
{
    'Name': 'financial-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'transaction'
}
```

**File: bank_transactions.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<bank_statement account_number="DE89370400440532013000" statement_date="2024-01-15" bank_code="DEUTDEFF">
    <transaction>
        <transaction_id>TXN20240115001</transaction_id>
        <transaction_date>2024-01-15T09:30:00Z</transaction_date>
        <value_date>2024-01-15</value_date>
        <amount>
            <value>-125.50</value>
            <currency>EUR</currency>
        </amount>
        <transaction_type>debit</transaction_type>
        <category>retail</category>
        <counterparty>
            <name>SuperMarkt GmbH</name>
            <account>DE12345678901234567890</account>
            <bank_code>COBADEFF</bank_code>
        </counterparty>
        <description>Grocery shopping - weekly supplies</description>
        <reference>REF-20240115-001</reference>
        <balance_after>
            <value>2874.50</value>
            <currency>EUR</currency>
        </balance_after>
        <location>
            <city>Berlin</city>
            <country>DE</country>
            <merchant_code>5411</merchant_code>
        </location>
    </transaction>
    <transaction>
        <transaction_id>TXN20240115002</transaction_id>
        <transaction_date>2024-01-15T14:22:00Z</transaction_date>
        <value_date>2024-01-15</value_date>
        <amount>
            <value>2500.00</value>
            <currency>EUR</currency>
        </amount>
        <transaction_type>credit</transaction_type>
        <category>salary</category>
        <counterparty>
            <name>Tech Solutions AG</name>
            <account>DE09876543210987654321</account>
            <bank_code>DEUTDEFF</bank_code>
        </counterparty>
        <description>Monthly salary - January 2024</description>
        <reference>SALARY-JAN-2024</reference>
        <balance_after>
            <value>5374.50</value>
            <currency>EUR</currency>
        </balance_after>
        <payroll_details>
            <gross_amount>3200.00</gross_amount>
            <tax_deduction>480.00</tax_deduction>
            <social_security>220.00</social_security>
            <net_amount>2500.00</net_amount>
        </payroll_details>
    </transaction>
</bank_statement>
```

## 6. RSS/News Feed XML

**Use case:** RSS feeds, news articles, content syndication

**Configuration:**
```python
{
    'Name': 'rss-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'item'
}
```

**File: news_feed.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:content="http://purl.org/rss/1.0/modules/content/">
    <channel>
        <title>Tech News Daily</title>
        <link>https://technews.example.com</link>
        <description>Latest technology news and updates</description>
        <language>en-US</language>
        <lastBuildDate>Mon, 15 Jan 2024 14:30:00 GMT</lastBuildDate>
        
        <item>
            <title>AI Revolution: New Language Models Transform Industry</title>
            <link>https://technews.example.com/articles/ai-revolution-2024</link>
            <description>Major breakthroughs in artificial intelligence are reshaping how businesses operate across multiple sectors.</description>
            <author>sarah.johnson@technews.example.com (Sarah Johnson)</author>
            <category>Artificial Intelligence</category>
            <pubDate>Mon, 15 Jan 2024 09:00:00 GMT</pubDate>
            <guid>https://technews.example.com/articles/ai-revolution-2024</guid>
            <content:encoded><![CDATA[
                <p>The artificial intelligence landscape has undergone dramatic changes in recent months, with new language models demonstrating unprecedented capabilities in reasoning, creativity, and problem-solving.</p>
                <p>Industry leaders report significant improvements in productivity and customer satisfaction after implementing these advanced AI systems.</p>
            ]]></content:encoded>
            <enclosure url="https://technews.example.com/images/ai-revolution.jpg" type="image/jpeg" length="245760"/>
            <tags>
                <tag>AI</tag>
                <tag>Machine Learning</tag>
                <tag>Technology</tag>
                <tag>Innovation</tag>
            </tags>
            <metrics>
                <views>15420</views>
                <shares>342</shares>
                <comments>89</comments>
            </metrics>
        </item>
        
        <item>
            <title>Quantum Computing Breakthrough: 1000-Qubit Processor Unveiled</title>
            <link>https://technews.example.com/articles/quantum-breakthrough-2024</link>
            <description>Researchers achieve new milestone in quantum computing with the development of a stable 1000-qubit processor.</description>
            <author>michael.chen@technews.example.com (Michael Chen)</author>
            <category>Quantum Computing</category>
            <pubDate>Mon, 15 Jan 2024 11:30:00 GMT</pubDate>
            <guid>https://technews.example.com/articles/quantum-breakthrough-2024</guid>
            <content:encoded><![CDATA[
                <p>A team of international researchers has successfully developed and tested a quantum processor containing over 1000 stable qubits, marking a significant leap forward in quantum computing capabilities.</p>
                <p>This breakthrough could accelerate progress in cryptography, drug discovery, and complex optimization problems.</p>
            ]]></content:encoded>
            <enclosure url="https://technews.example.com/images/quantum-processor.jpg" type="image/jpeg" length="187392"/>
            <tags>
                <tag>Quantum Computing</tag>
                <tag>Research</tag>
                <tag>Innovation</tag>
                <tag>Science</tag>
            </tags>
            <metrics>
                <views>8932</views>
                <shares>156</shares>
                <comments>45</comments>
            </metrics>
        </item>
    </channel>
</rss>
```

## 7. E-commerce Product Catalog XML

**Use case:** Product catalogs, inventory management, retail data

**Configuration:**
```python
{
    'Name': 'ecommerce-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'product'
}
```

**File: product_catalog.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<product_catalog store_id="STORE-001" catalog_version="2.1" last_updated="2024-01-15T12:00:00Z">
    <product>
        <sku>LAPTOP-GAMING-001</sku>
        <name>UltraGaming Pro X1</name>
        <brand>GameTech</brand>
        <category>
            <primary>Electronics</primary>
            <secondary>Computers</secondary>
            <tertiary>Gaming Laptops</tertiary>
        </category>
        <pricing>
            <retail_price currency="USD">2199.99</retail_price>
            <sale_price currency="USD">1899.99</sale_price>
            <cost currency="USD">1400.00</cost>
            <margin_percent>35.7</margin_percent>
        </pricing>
        <inventory>
            <stock_quantity>12</stock_quantity>
            <reserved_quantity>3</reserved_quantity>
            <available_quantity>9</available_quantity>
            <reorder_level>5</reorder_level>
            <supplier_lead_time_days>7</supplier_lead_time_days>
        </inventory>
        <specifications>
            <display>
                <size_inches>17.3</size_inches>
                <resolution>1920x1080</resolution>
                <refresh_rate_hz>144</refresh_rate_hz>
                <panel_type>IPS</panel_type>
            </display>
            <processor>
                <brand>Intel</brand>
                <model>Core i7-12700H</model>
                <cores>14</cores>
                <base_clock_ghz>2.3</base_clock_ghz>
                <boost_clock_ghz>4.7</boost_clock_ghz>
            </processor>
            <memory>
                <capacity_gb>32</capacity_gb>
                <type>DDR4</type>
                <speed_mhz>3200</speed_mhz>
                <slots_total>2</slots_total>
                <slots_used>2</slots_used>
            </memory>
            <storage>
                <primary>
                    <type>NVMe SSD</type>
                    <capacity_gb>1024</capacity_gb>
                    <interface>PCIe 4.0</interface>
                </primary>
            </storage>
            <graphics>
                <brand>NVIDIA</brand>
                <model>GeForce RTX 4070</model>
                <vram_gb>12</vram_gb>
            </graphics>
        </specifications>
        <dimensions>
            <length_mm>395</length_mm>
            <width_mm>260</width_mm>
            <height_mm>23</height_mm>
            <weight_kg>2.8</weight_kg>
        </dimensions>
        <certifications>
            <certification name="ENERGY_STAR" valid_until="2025-12-31"/>
            <certification name="FCC" valid_until="2026-06-30"/>
            <certification name="CE" valid_until="2025-12-31"/>
        </certifications>
        <media>
            <images>
                <image type="primary" url="https://cdn.example.com/products/laptop-gaming-001-1.jpg"/>
                <image type="gallery" url="https://cdn.example.com/products/laptop-gaming-001-2.jpg"/>
                <image type="gallery" url="https://cdn.example.com/products/laptop-gaming-001-3.jpg"/>
            </images>
            <videos>
                <video type="demo" url="https://cdn.example.com/videos/laptop-gaming-001-demo.mp4" duration_seconds="120"/>
            </videos>
        </media>
        <reviews>
            <average_rating>4.7</average_rating>
            <total_reviews>234</total_reviews>
            <rating_distribution>
                <stars rating="5" count="156"/>
                <stars rating="4" count="58"/>
                <stars rating="3" count="15"/>
                <stars rating="2" count="3"/>
                <stars rating="1" count="2"/>
            </rating_distribution>
        </reviews>
        <seo>
            <meta_title>UltraGaming Pro X1 - High Performance Gaming Laptop</meta_title>
            <meta_description>Experience ultimate gaming performance with the UltraGaming Pro X1 featuring RTX 4070 graphics and Intel i7 processor.</meta_description>
            <keywords>gaming laptop, RTX 4070, Intel i7, high performance, 17 inch</keywords>
        </seo>
    </product>
</product_catalog>
```

## 8. Healthcare/Medical XML

**Use case:** Medical records, patient data, healthcare systems

**Configuration:**
```python
{
    'Name': 'healthcare-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'patient_record'
}
```

**File: patient_records.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<medical_records facility="General Hospital" department="Internal Medicine" record_date="2024-01-15">
    <patient_record>
        <patient_id>PAT-001234</patient_id>
        <demographics>
            <name>
                <first_name>John</first_name>
                <last_name>Smith</last_name>
                <middle_initial>A</middle_initial>
            </name>
            <date_of_birth>1985-03-15</date_of_birth>
            <gender>Male</gender>
            <social_security>***-**-5678</social_security>
            <contact>
                <phone>+1-555-0123</phone>
                <email>john.smith@email.com</email>
                <address>
                    <street>123 Main Street</street>
                    <city>Boston</city>
                    <state>MA</state>
                    <zip>02101</zip>
                </address>
            </contact>
        </demographics>
        <insurance>
            <provider>BlueCross BlueShield</provider>
            <policy_number>BC123456789</policy_number>
            <group_number>GRP001</group_number>
            <effective_date>2023-01-01</effective_date>
            <expiration_date>2024-12-31</expiration_date>
        </insurance>
        <visit>
            <visit_id>VISIT-20240115-001</visit_id>
            <visit_date>2024-01-15T09:30:00Z</visit_date>
            <visit_type>routine_checkup</visit_type>
            <attending_physician>Dr. Sarah Wilson</attending_physician>
            <chief_complaint>Annual physical examination</chief_complaint>
            <vital_signs>
                <blood_pressure>
                    <systolic>120</systolic>
                    <diastolic>80</diastolic>
                    <unit>mmHg</unit>
                </blood_pressure>
                <heart_rate unit="bpm">72</heart_rate>
                <temperature unit="fahrenheit">98.6</temperature>
                <weight unit="lbs">175</weight>
                <height unit="inches">70</height>
                <bmi>25.1</bmi>
            </vital_signs>
            <diagnosis>
                <primary>
                    <icd10_code>Z00.00</icd10_code>
                    <description>Encounter for general adult medical examination without abnormal findings</description>
                </primary>
            </diagnosis>
            <medications>
                <medication>
                    <name>Lisinopril</name>
                    <dosage>10mg</dosage>
                    <frequency>once daily</frequency>
                    <route>oral</route>
                    <prescribing_physician>Dr. Sarah Wilson</prescribing_physician>
                </medication>
            </medications>
            <lab_results>
                <test name="Complete Blood Count" date="2024-01-15">
                    <result name="White Blood Cells" value="7.2" unit="K/uL" reference_range="4.0-11.0"/>
                    <result name="Red Blood Cells" value="4.5" unit="M/uL" reference_range="4.2-5.4"/>
                    <result name="Hemoglobin" value="14.2" unit="g/dL" reference_range="12.0-16.0"/>
                    <result name="Hematocrit" value="42.1" unit="%" reference_range="36.0-46.0"/>
                </test>
            </lab_results>
            <notes>Patient appears healthy. Continue current medication regimen. Next visit scheduled in 12 months.</notes>
        </visit>
    </patient_record>
</medical_records>
```

## 9. Configuration/Settings XML

**Use case:** Application configurations, system settings, deployment files

**Configuration:**
```python
{
    'Name': 'config-xml-classifier',
    'Classification': 'xml',
    'RowTag': 'application'
}
```

**File: application_configs.xml**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<configurations environment="production" version="1.2.1" last_updated="2024-01-15T14:00:00Z">
    <application>
        <app_name>e-commerce-api</app_name>
        <app_version>2.5.3</app_version>
        <deployment>
            <region>us-east-1</region>
            <availability_zones>
                <zone>us-east-1a</zone>
                <zone>us-east-1b</zone>
                <zone>us-east-1c</zone>
            </availability_zones>
            <instance_type>c5.2xlarge</instance_type>
            <min_instances>3</min_instances>
            <max_instances>20</max_instances>
            <desired_capacity>5</desired_capacity>
        </deployment>
        <database>
            <primary>
                <engine>postgresql</engine>
                <version>14.9</version>
                <instance_class>db.r5.xlarge</instance_class>
                <storage_gb>1000</storage_gb>
                <multi_az>true</multi_az>
                <backup_retention_days>7</backup_retention_days>
                <connection_pool>
                    <min_connections>5</min_connections>
                    <max_connections>50</max_connections>
                    <idle_timeout_seconds>300</idle_timeout_seconds>
                </connection_pool>
            </primary>
            <read_replicas>
                <replica>
                    <instance_class>db.r5.large</instance_class>
                    <region>us-east-1</region>
                </replica>
                <replica>
                    <instance_class>db.r5.large</instance_class>
                    <region>us-west-2</region>
                </replica>
            </read_replicas>
        </database>
        <cache>
            <engine>redis</engine>
            <version>7.0</version>
            <node_type>cache.r6g.large</node_type>
            <num_cache_nodes>3</num_cache_nodes>
            <ttl_default_seconds>3600</ttl_default_seconds>
        </cache>
        <security>
            <authentication>
                <method>jwt</method>
                <secret_rotation_days>30</secret_rotation_days>
                <token_expiry_minutes>60</token_expiry_minutes>
            </authentication>
            <encryption>
                <data_at_rest>true</data_at_rest>
                <data_in_transit>true</data_in_transit>
                <key_management_service>aws-kms</key_management_service>
            </encryption>
            <firewall>
                <allowed_ips>
                    <ip>10.0.0.0/8</ip>
                    <ip>172.16.0.0/12</ip>
                    <ip>192.168.0.0/16</ip>
                </allowed_ips>
                <rate_limiting>
                    <requests_per_minute>1000</requests_per_minute>
                    <burst_limit>1500</burst_limit>
                </rate_limiting>
            </firewall>
        </security>
        <monitoring>
            <metrics>
                <enabled>true</enabled>
                <retention_days>30</retention_days>
                <detailed_monitoring>true</detailed_monitoring>
            </metrics>
            <logging>
                <level>INFO</level>
                <retention_days>14</retention_days>
                <structured_logging>true</structured_logging>
            </logging>
            <alerts>
                <cpu_threshold_percent>80</cpu_threshold_percent>
                <memory_threshold_percent>85</memory_threshold_percent>
                <disk_threshold_percent>90</disk_threshold_percent>
                <error_rate_threshold_percent>5</error_rate_threshold_percent>
            </alerts>
        </monitoring>
        <features>
            <feature name="payment_processing" enabled="true" version="2.1"/>
            <feature name="recommendation_engine" enabled="true" version="1.8"/>
            <feature name="analytics_tracking" enabled="true" version="3.2"/>
            <feature name="a_b_testing" enabled="false" version="1.0"/>
        </features>
    </application>
</configurations>
```

## Terraform Configuration for XML Classifiers

Here's the complete Terraform configuration to create all these XML classifiers:

```hcl
# Simple XML Classifier
resource "aws_glue_classifier" "simple_xml" {
  name = "simple-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "employee"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "employee-data"
  }
}

# Nested XML Classifier
resource "aws_glue_classifier" "nested_xml" {
  name = "nested-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "order"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "order-processing"
  }
}

# XML with Attributes Classifier
resource "aws_glue_classifier" "xml_attributes" {
  name = "xml-attributes-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "product"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "product-catalog"
  }
}

# XML Log Classifier
resource "aws_glue_classifier" "xml_log" {
  name = "xml-log-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "log_entry"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "application-logs"
  }
}

# Financial XML Classifier
resource "aws_glue_classifier" "financial_xml" {
  name = "financial-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "transaction"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "financial-data"
  }
}

# RSS/News Feed XML Classifier
resource "aws_glue_classifier" "rss_xml" {
  name = "rss-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "item"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "content-syndication"
  }
}

# E-commerce Product Catalog XML Classifier
resource "aws_glue_classifier" "ecommerce_xml" {
  name = "ecommerce-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "product"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "product-data"
  }
}

# Healthcare XML Classifier
resource "aws_glue_classifier" "healthcare_xml" {
  name = "healthcare-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "patient_record"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "medical-records"
  }
}

# Configuration XML Classifier
resource "aws_glue_classifier" "config_xml" {
  name = "config-xml-classifier"
  
  xml_classifier {
    classification = "xml"
    row_tag        = "application"
  }
  
  tags = {
    Environment = "production"
    Purpose     = "configuration-data"
  }
}

# Output classifier names for reference
output "xml_classifier_names" {
  description = "Names of created XML classifiers"
  value = [
    aws_glue_classifier.simple_xml.name,
    aws_glue_classifier.nested_xml.name,
    aws_glue_classifier.xml_attributes.name,
    aws_glue_classifier.xml_log.name,
    aws_glue_classifier.financial_xml.name,
    aws_glue_classifier.rss_xml.name,
    aws_glue_classifier.ecommerce_xml.name,
    aws_glue_classifier.healthcare_xml.name,
    aws_glue_classifier.config_xml.name
  ]
}

# Data sources to reference existing classifiers
data "aws_glue_classifier" "simple_xml" {
  name = aws_glue_classifier.simple_xml.name
}
```

## Complete Terraform Module Structure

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
      Project     = "glue-classifiers"
      ManagedBy   = "terraform"
      Environment = var.environment
    }
  }
}

# Local variables for common configurations
locals {
  common_tags = {
    Project     = "glue-classifiers"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
  
  xml_classifiers = {
    simple = {
      name           = "simple-xml-classifier"
      classification = "xml"
      row_tag        = "employee"
      purpose        = "employee-data"
    }
    nested = {
      name           = "nested-xml-classifier"
      classification = "xml"
      row_tag        = "order"
      purpose        = "order-processing"
    }
    attributes = {
      name           = "xml-attributes-classifier"
      classification = "xml"
      row_tag        = "product"
      purpose        = "product-catalog"
    }
    logs = {
      name           = "xml-log-classifier"
      classification = "xml"
      row_tag        = "log_entry"
      purpose        = "application-logs"
    }
    financial = {
      name           = "financial-xml-classifier"
      classification = "xml"
      row_tag        = "transaction"
      purpose        = "financial-data"
    }
    rss = {
      name           = "rss-xml-classifier"
      classification = "xml"
      row_tag        = "item"
      purpose        = "content-syndication"
    }
    ecommerce = {
      name           = "ecommerce-xml-classifier"
      classification = "xml"
      row_tag        = "product"
      purpose        = "product-data"
    }
    healthcare = {
      name           = "healthcare-xml-classifier"
      classification = "xml"
      row_tag        = "patient_record"
      purpose        = "medical-records"
    }
    config = {
      name           = "config-xml-classifier"
      classification = "xml"
      row_tag        = "application"
      purpose        = "configuration-data"
    }
  }
}

# Create XML classifiers using for_each
resource "aws_glue_classifier" "xml_classifiers" {
  for_each = local.xml_classifiers
  
  name = each.value.name
  
  xml_classifier {
    classification = each.value.classification
    row_tag        = each.value.row_tag
  }
  
  tags = merge(local.common_tags, {
    Purpose    = each.value.purpose
    DataFormat = "xml"
    RowTag     = each.value.row_tag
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

variable "create_csv_classifiers" {
  description = "Whether to create CSV classifiers"
  type        = bool
  default     = true
}

variable "create_json_classifiers" {
  description = "Whether to create JSON classifiers"
  type        = bool
  default     = true
}

variable "create_xml_classifiers" {
  description = "Whether to create XML classifiers"
  type        = bool
  default     = true
}

variable "custom_xml_classifiers" {
  description = "Map of custom XML classifiers to create"
  type = map(object({
    name           = string
    classification = string
    row_tag        = string
    purpose        = string
  }))
  default = {}
}

variable "additional_tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
```

### outputs.tf
```hcl
output "xml_classifier_names" {
  description = "Names of created XML classifiers"
  value       = [for classifier in aws_glue_classifier.xml_classifiers : classifier.name]
}

output "xml_classifier_details" {
  description = "Details of all XML classifiers"
  value = {
    for k, classifier in aws_glue_classifier.xml_classifiers : k => {
      name           = classifier.name
      row_tag        = classifier.xml_classifier[0].row_tag
      classification = classifier.xml_classifier[0].classification
    }
  }
}

output "xml_classifier_arns" {
  description = "ARNs of created XML classifiers"
  value       = [for classifier in aws_glue_classifier.xml_classifiers : classifier.id]
}
```

### terraform.tfvars.example
```hcl
aws_region  = "us-east-1"
environment = "prod"

create_csv_classifiers  = true
create_json_classifiers = true
create_xml_classifiers  = true

# Custom XML classifiers
custom_xml_classifiers = {
  custom_inventory = {
    name           = "custom-inventory-xml-classifier"
    classification = "inventory-xml"
    row_tag        = "inventory_item"
    purpose        = "inventory-management"
  }
  custom_events = {
    name           = "custom-events-xml-classifier"
    classification = "events-xml"
    row_tag        = "event"
    purpose        = "event-tracking"
  }
}

additional_tags = {
  Owner       = "data-engineering-team"
  CostCenter  = "engineering"
  Compliance  = "gdpr"
}
```

## JSON and CSV Classifiers in Terraform

### JSON Classifiers
```hcl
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

### CSV Classifiers
```hcl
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

## Deployment Commands

### Initialize and Deploy
```bash
# Initialize Terraform
terraform init

# Plan the deployment
terraform plan -var-file="terraform.tfvars"

# Apply the configuration
terraform apply -var-file="terraform.tfvars"

# Destroy resources (when needed)
terraform destroy -var-file="terraform.tfvars"
```

### Validate Configuration
```bash
# Validate Terraform syntax
terraform validate

# Format Terraform files
terraform fmt -recursive

# Check for security issues (if using tfsec)
tfsec .
```

## Python Code Alternative

For comparison, here's the Python equivalent:

```python
import boto3
import json

def create_xml_classifiers():
    glue_client = boto3.client('glue')
    
    classifiers = [
        {
            'Name': 'simple-xml-classifier',
            'Classification': 'xml',
            'RowTag': 'employee'
        },
        {
            'Name': 'nested-xml-classifier', 
            'Classification': 'xml',
            'RowTag': 'order'
        },
        {
            'Name': 'xml-attributes-classifier',
            'Classification': 'xml', 
            'RowTag': 'product'
        }
        # ... more classifiers
    ]
    
    for classifier_config in classifiers:
        try:
            response = glue_client.create_classifier(
                XmlClassifier=classifier_config
            )
            print(f"Created classifier: {classifier_config['Name']}")
        except Exception as e:
            print(f"Error creating {classifier_config['Name']}: {str(e)}")

if __name__ == "__main__":
    create_xml_classifiers()
```