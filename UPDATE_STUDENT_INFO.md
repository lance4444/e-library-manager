# 🎓 如何更新学生信息

## 📝 需要修改的文件

你需要在两个文件中替换 `[YOUR NAME HERE]` 和 `[YOUR STUDENT ID]`：

### 1. 注册页面
**文件:** `lib/pages/register_page.dart`

**第 115 行:**
```dart
'Student Name: [YOUR NAME HERE]',
```
改为：
```dart
'Student Name: 你的名字',
```

**第 124 行:**
```dart
'Student ID: [YOUR STUDENT ID]',
```
改为：
```dart
'Student ID: 你的学号',
```

### 2. 登录页面
**文件:** `lib/pages/login_page.dart`

**第 105 行:**
```dart
'Student Name: [YOUR NAME HERE]',
```
改为：
```dart
'Student Name: 你的名字',
```

**第 114 行:**
```dart
'Student ID: [YOUR STUDENT ID]',
```
改为：
```dart
'Student ID: 你的学号',
```

---

## 🚀 快速替换方法

### 方法 1：使用 VS Code 全局替换

1. 按 `Ctrl + Shift + H` 打开全局替换
2. 在 "Search" 框输入: `[YOUR NAME HERE]`
3. 在 "Replace" 框输入: `你的名字`
4. 点击 "Replace All"
5. 重复步骤替换 `[YOUR STUDENT ID]` 为 `你的学号`

### 方法 2：手动编辑

1. 打开 `lib/pages/register_page.dart`
2. 找到第 115 和 124 行
3. 替换文字
4. 保存文件
5. 对 `lib/pages/login_page.dart` 重复相同步骤

---

## ✅ 验证

运行应用查看效果：
```bash
flutter run -d chrome
```

你应该在页面顶部看到你的名字和学号！

---

## 📸 截图准备

替换信息后，按照 `ASSIGNMENT_DOCUMENTATION.md` 中的指南截图：

1. ✅ 注册页面（显示你的名字和学号）
2. ✅ 注册成功消息
3. ✅ 登录页面（显示你的名字和学号）
4. ✅ 登录成功后的主页

记得在截图中清楚显示你的名字和学号！
