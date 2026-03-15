import gleam/io
import gleam/int
import gleam/string
import gleam/bool
import gleam/float

// 全局常量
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

  // 变量绑定 (let)
  let x = 10
  let y = 20
  let sum = x + y
  io.println("求和: " <> int.to_string(sum))

  // 不可变变量 - Gleam 中所有变量都是不可变的
  // 下面的代码是错误的: x = x + 1

  // 如果需要新值，创建新变量
  let x_plus_one = x + 1
  io.println("x + 1: " <> int.to_string(x_plus_one))

  // ========== 字符串操作 ==========

  // 字符串连接
  let greeting = "Hello, " <> name <> "!"
  io.println(greeting)

  // 字符串长度
  let length = string.length(name)
  io.println("名字长度: " <> int.to_string(length))

  // ========== 类型推导 ==========

  // Gleam 会自动推导类型，可以省略类型标注
  let _auto_int = 42       // 推导为 Int
  let _auto_str = "text"   // 推导为 String
  let _auto_bool = False    // 推导为 Bool

  io.println("自动推导类型工作正常")

  // ========== 全局常量 ==========

  io.println("最大尺寸: " <> int.to_string(max_size))
  io.println("应用名称: " <> app_name)

  io.println("=== Demo 完成 ===")
}
