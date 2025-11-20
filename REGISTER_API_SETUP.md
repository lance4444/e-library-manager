# 📝 注册功能设置指南

## 🚀 快速开始

### 1️⃣ 在 VM 服务器上设置 PHP API

#### 连接到 VM
```bash
ssh root@10.0.2.15
```

#### 创建 API 文件
```bash
# 创建目录
mkdir -p /var/www/html/api
cd /var/www/html/api

# 创建数据库配置文件
nano db_config.php
```

**复制以下内容到 `db_config.php`：**
```php
<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'audiobook_db');

function getDBConnection() {
    $conn = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
    
    if ($conn->connect_error) {
        die(json_encode([
            'success' => false,
            'message' => 'Database connection failed: ' . $conn->connect_error
        ]));
    }
    
    return $conn;
}
?>
```

#### 创建注册 API
```bash
nano register.php
```

**复制以下内容到 `register.php`：**
```php
<?php
require_once 'db_config.php';

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['success' => false, 'message' => 'Method not allowed']);
    exit();
}

$input = json_decode(file_get_contents('php://input'), true);

$required_fields = ['username', 'email', 'password'];
foreach ($required_fields as $field) {
    if (!isset($input[$field]) || empty(trim($input[$field]))) {
        http_response_code(400);
        echo json_encode(['success' => false, 'message' => "Missing required field: $field"]);
        exit();
    }
}

$username = trim($input['username']);
$email = trim($input['email']);
$password = $input['password'];

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Invalid email format']);
    exit();
}

if (strlen($password) < 6) {
    http_response_code(400);
    echo json_encode(['success' => false, 'message' => 'Password must be at least 6 characters']);
    exit();
}

$conn = getDBConnection();

$stmt = $conn->prepare("SELECT id FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    http_response_code(409);
    echo json_encode(['success' => false, 'message' => 'Username already exists']);
    $stmt->close();
    $conn->close();
    exit();
}
$stmt->close();

$stmt = $conn->prepare("SELECT id FROM users WHERE email = ?");
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    http_response_code(409);
    echo json_encode(['success' => false, 'message' => 'Email already exists']);
    $stmt->close();
    $conn->close();
    exit();
}
$stmt->close();

$hashed_password = password_hash($password, PASSWORD_DEFAULT);

$stmt = $conn->prepare("INSERT INTO users (username, email, password, created_at) VALUES (?, ?, ?, NOW())");
$stmt->bind_param("sss", $username, $email, $hashed_password);

if ($stmt->execute()) {
    $user_id = $stmt->insert_id;
    
    http_response_code(201);
    echo json_encode([
        'success' => true,
        'message' => 'User registered successfully',
        'user' => [
            'id' => $user_id,
            'username' => $username,
            'email' => $email
        ]
    ]);
} else {
    http_response_code(500);
    echo json_encode(['success' => false, 'message' => 'Failed to register user: ' . $stmt->error]);
}

$stmt->close();
$conn->close();
?>
```

#### 设置文件权限
```bash
chmod 644 /var/www/html/api/*.php
chown www-data:www-data /var/www/html/api/*.php
```

### 2️⃣ 创建数据库表

```bash
mysql -u root -p
```

在 MySQL 中执行：
```sql
CREATE DATABASE IF NOT EXISTS audiobook_db;
USE audiobook_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 查看表结构
DESCRIBE users;
```

### 3️⃣ 配置 Flutter 应用

#### 更新 API 端点
打开 `lib/services/auth_service.dart`，修改第 12 行：

```dart
static const String PHP_SERVER = 'http://10.0.2.15';
```

根据你的网络配置修改：
- **桥接网络**：使用 VM 的实际 IP（如 `http://192.168.1.100`）
- **NAT + 端口转发**：使用 `http://localhost:8080`
- **Host-Only**：使用 Host-Only IP（如 `http://192.168.56.10`）

### 4️⃣ 测试 API

#### 使用 curl 测试
```bash
curl -X POST http://10.0.2.15/api/register.php \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123"
  }'
```

**预期响应（成功）：**
```json
{
  "success": true,
  "message": "User registered successfully",
  "user": {
    "id": 1,
    "username": "testuser",
    "email": "test@example.com"
  }
}
```

#### 在 Flutter 中测试
在你的 app 中添加导航到注册页面：

```dart
// 在任何页面添加按钮
ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterPage()),
    );
  },
  child: const Text('Register'),
)
```

## 📁 已创建的文件

### Flutter 文件
- ✅ `lib/models/user.dart` - 用户数据模型
- ✅ `lib/services/auth_service.dart` - 认证服务（注册/登录）
- ✅ `lib/pages/register_page.dart` - 注册页面 UI

### PHP 文件（需要在 VM 上创建）
- ⚠️ `/var/www/html/api/db_config.php` - 数据库配置
- ⚠️ `/var/www/html/api/register.php` - 注册 API 端点

## 🔧 故障排除

### 问题 1：无法连接到服务器
```
❌ Error: Connection refused
```

**解决方案：**
1. 检查 VM 网络配置（桥接 vs NAT）
2. 确认 Apache/Nginx 正在运行：
   ```bash
   systemctl status apache2
   # 或
   systemctl status nginx
   ```
3. 检查防火墙：
   ```bash
   ufw status
   ufw allow 80/tcp
   ```

### 问题 2：CORS 错误
```
❌ Access to XMLHttpRequest has been blocked by CORS policy
```

**解决方案：**
确保 `db_config.php` 包含 CORS 头部（已包含在上面的代码中）

### 问题 3：数据库连接失败
```
❌ Database connection failed
```

**解决方案：**
1. 检查 MySQL 是否运行：
   ```bash
   systemctl status mysql
   ```
2. 验证数据库凭据在 `db_config.php` 中正确
3. 确保数据库 `audiobook_db` 已创建

### 问题 4：用户已存在
```
⚠️ Username already exists
```

**解决方案：**
这是正常的验证。使用不同的用户名或删除测试用户：
```sql
DELETE FROM users WHERE username = 'testuser';
```

## 🎯 下一步

1. **创建登录 API** (`login.php`)
2. **添加 JWT 令牌认证**
3. **创建登录页面**
4. **添加会话管理**
5. **实现密码重置功能**

## 📞 API 端点总结

| 方法 | 端点 | 描述 | 状态 |
|------|------|------|------|
| POST | `/api/register.php` | 注册新用户 | ✅ 完成 |
| POST | `/api/login.php` | 用户登录 | ⏳ 待创建 |

## 🔐 安全建议

1. ✅ 密码使用 `password_hash()` 加密
2. ✅ SQL 注入防护（使用预处理语句）
3. ✅ 输入验证（邮箱、密码长度）
4. ⚠️ 建议添加：
   - HTTPS 加密
   - 速率限制
   - JWT 令牌认证
   - 邮箱验证
