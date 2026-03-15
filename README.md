# Gleam 变量与类型

## 简介

本 Demo 展示 Gleam 语言的基本类型和变量使用方法。

Gleam 是一种静态类型语言，但支持强大的类型推导。这意味着你可以在大多数情况下省略类型标注，让编译器自动推断类型。

## 基本原理

### 静态类型 vs 类型推导

传统的静态类型语言（如 Java、C++）要求程序员显式声明变量类型：

```java
int age = 25;  // 必须写明类型
String name = "Alice";
```

而 Gleam 具有**类型推导**能力，可以根据变量的值自动推断类型：

```gleam
let age = 25       // 自动推断为 Int
let name = "Alice" // 自动推断为 String
```

## 启动和使用

### 环境要求

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 基本类型

Gleam 的主要基本类型：

| 类型 | 说明 | 示例 |
|------|------|------|
| `Int` | 整数 | `25`, `42`, `-10` |
| `Float` | 浮点数 | `19.99`, `3.14` |
| `String` | 字符串 | `"Hello"`, `"Gleam"` |
| `Bool` | 布尔值 | `True`, `False` |
| `Nil` | 空值 | `Nil` |

### 变量绑定

使用 `let` 关键字绑定变量：

```gleam
let age = 25
let name = "Alice"
let is_student = True
```

**重要**：Gleam 中的变量是**不可变的**。一旦绑定，就不能修改：

```gleam
let x = 10
// x = x + 1  // 错误！不能修改

// 如果需要新值，创建新变量
let x_plus_one = x + 1
```

这是函数式编程的核心原则，带来以下好处：
- **减少 bug** - 避免意外的变量修改
- **易于推理** - 变量含义始终一致
- **便于并发** - 不存在竞态条件

### 类型标注

虽然 Gleam 可以自动推导类型，但显式标注可以提高代码可读性和类型安全：

```gleam
// 显式类型标注
let age: Int = 25
let price: Float = 19.99
let name: String = "Alice"
let is_student: Bool = True
```

### 字符串操作

```gleam
import gleam/string

// 字符串连接
let greeting = "Hello, " <> name <> "!"

// 字符串长度
let length = string.length(name)
```

### 类型转换

```gleam
import gleam/int
import gleam/float
import gleam/bool

// 转换为字符串
int.to_string(25)       // -> "25"
float.to_string(19.99)  // -> "19.99"
bool.to_string(True)     // -> "True"

// 字符串转数字
int.parse("42")          // -> Ok(42)
int.parse("abc")         // -> Error(Nil)
```

### 全局常量

使用 `const` 定义编译时常量：

```gleam
const max_size: Int = 100
const app_name: String = "MyApp"

pub fn main() -> Nil {
  // 在函数中使用常量
  io.println(int.to_string(max_size))
}
```

**注意**：
- 常量必须使用小写字母开头
- 常量不能定义在函数内部，必须在模块顶层
- 常量值必须在编译时确定

## 关键代码详解

以下是本 Demo 的完整代码：

```gleam
import gleam/io
import gleam/int
import gleam/string
import gleam/bool
import gleam/float

// 全局常量 - 定义在模块顶层，使用小写开头
const max_size: Int = 100
const app_name: String = "MyApp"

pub fn main() -> Nil {
  // ========== 基本类型 ==========

  // 整数 (Int)
  let age: Int = 25
  io.println("整数: " <> int.to_string(age))

  // 浮点数 (Float)
  let price: Float = 19.99
  io.println("浮点数: " <> float.to_string(price))

  // 字符串 (String)
  let name: String = "Alice"
  io.println("字符串: " <> name)

  // 布尔值 (Bool)
  let is_student: Bool = True
  io.println("布尔值: " <> bool.to_string(is_student))

  // ========== 变量使用 ==========

  // 变量绑定 - 使用 let
  let x = 10
  let y = 20
  let sum = x + y

  // 不可变 - 如果需要新值，创建新变量
  let x_plus_one = x + 1

  // ========== 字符串操作 ==========

  // 字符串连接使用 <>
  let greeting = "Hello, " <> name <> "!"
  // 字符串长度
  let length = string.length(name)

  // ========== 全局常量 ==========
  // 在函数中使用 const 定义的常量
  io.println("最大尺寸: " <> int.to_string(max_size))
  io.println("应用名称: " <> app_name)
}
```

### 关键点说明

1. **类型标注位置**：标注在变量名后、值前，格式是 `变量名: 类型 = 值`

2. **字符串连接**：使用 `<>` 运算符，而不是 `+`

3. **模块导入**：使用 `import` 导入模块，调用函数时用 `模块名.函数名` 格式

4. **不可变性**：所有变量绑定后不可修改，这是 Gleam 的核心设计原则

## 总结

- 使用 `let` 绑定变量
- 所有变量不可变，修改值需要创建新变量
- 类型标注可选，Gleam 会自动推导
- 使用 `const` 定义全局常量（必须小写开头）
- 字符串连接使用 `<>` 运算符
