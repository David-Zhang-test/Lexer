# ToyC 词法分析器

这是一个用 OCaml 编写的 ToyC 语言词法分析器。

## 项目结构

```
exp1_lex/
├── dune-project          # Dune 项目配置
├── bin/                  # 可执行文件源码
│   ├── dune             # Dune 构建配置
│   ├── token.ml         # Token 定义
│   ├── lexer.ml         # 词法分析器实现
│   └── main.ml          # 主程序入口
├── test/                # 测试文件目录（可选）
└── README.md            # 项目说明
```

## 依赖环境

- OCaml >= 4.14
- Dune >= 3.0

## 构建项目

```bash
# 构建项目
dune build

# 运行词法分析器
dune exec bin/main.exe < input.toyc

# 或者直接运行编译好的可执行文件
./_build/default/bin/main.exe < input.toyc
```

## 使用方法

词法分析器从标准输入读取 ToyC 源代码，输出格式为：

```
<序号>:<Token类型>:"<Token内容>"
```

### 示例

输入文件 `test.toyc`:
```c
int main() {
    int x = 42;
    return x;
}
```

运行：
```bash
dune exec bin/main.exe < test.toyc
```

输出：
```
0:Int:"int"
1:Ident:"main"
2:(:"("
3:):")"
4:{:"{"
...
```

## 支持的 Token 类型

### 关键字
- `int`, `void`, `if`, `else`, `while`, `break`, `continue`, `return`

### 运算符
- 算术：`+`, `-`, `*`, `/`, `%`
- 关系：`==`, `!=`, `<`, `>`, `<=`, `>=`
- 逻辑：`!`, `&&`, `||`
- 赋值：`=`

### 分隔符
- `(`, `)`, `{`, `}`, `;`, `,`

### 标识符和字面值
- 标识符：以字母或下划线开头，后跟字母、数字或下划线
- 数字：十进制整数

### 注释
- 单行注释：`// ...`
- 多行注释：`/* ... */`

## 清理构建

```bash
dune clean
```
