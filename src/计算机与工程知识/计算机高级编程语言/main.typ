#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style

== 计算机高级编程语言

=== Typescript 中的类型检查

作为 JS 的超集，TS 为 JS 引入了开发与编译期的类型检查。有必要了解 TS 的类型系统以充分发挥该语言的类型安全特性。

==== Typescript 中的类型种类

Typescript 具备七种原始类型，分别是 `string` `number` `boolean` `null` `undefined` 以及 `symbol` 和 `bigint`。

使用 `typeof` 关键字可以解析变量或表达式的类型，返回一个 `string` 表明结果。
```ts
let val1: number = 30

console.log(`val1 = ${val1}, typeof val1 = ${typeof val1}`)
console.log(`typeof(typeof val1) = ${typeof typeof val1}`)
```
```sh
val1 = 30, typeof val1 = number
typeof(typeof val1) = string
```

`undefined` 出现于变量初始化但是没有赋值，或可选参数没有填入，或 `?.` 访问字段不存在时。`null` 是表明空值，可以由用户传入。

可以使用集合构造语法来构造类型集合，例如，指明联合类型、数组、元组
```ts
let val2: string | number = "12"
val2 = 12

let val3: (number | boolean)[] = [1, 14, false, true]
console.log(`val3[0] = ${val3[0]}, type = ${typeof val3[0]}`)
console.log(`val3[2] = ${val3[2]}, type = ${typeof val3[2]}`)

let val4: [number, string, boolean] = [17, "YK", false]
```

除了上述的基本类型和联合类型，还有一类特殊类型为对象类型，对象是一系列字段和方法的集合，统称 `object`，对象类型可以由类实例化得到，也可以由 `{}` 大括号定义。
```ts
class Counter {
    count: number = 0
    increase() {
        this.count += 1
    }
}

const a = new Counter();
const b = {
    count: 0,
    increase() {
        this.count += 1
    }
}

console.log(typeof a, typeof b)
```
```sh
object object
```

==== Typescript 中的类型检查

类型检查发生于任何赋值时机，当赋值时，右值对应的类型是左值承诺接受类型的子元素或子集，例如
```ts
let target: string | number = 42
```
`42` 作为 `number` 类型的字面量，是 `string | number` 联合类型的子集，所以赋值合法。

像这样右值的类型是左值的子集的赋值规则，被称作协变。

有时，右值的类型是左值的子集反而造成不安全行为，例如
```ts
type Handler = (arg: string | number) => string
const handler: Handler = (arg: string) => {
    return `Wrapped: ${arg}`
}
```
```sh
错误: 不能将类型“(arg: string) => string”分配给类型“Handler”。
  参数“arg”和“arg” 的类型不兼容。
    不能将类型“string | number”分配给类型“string”。
      不能将类型“number”分配给类型“string”。
```

因为 `Handler` 本身被设计用于接收 `string | number` 类型的参数，但是传入实例的接受能力仅限于 `string`，无法完成承诺。

对应的，反过来就合法
```ts
type Handler = (arg: string) => string
const handler: Handler = (arg: string | number) => {
    return `Wrapped: ${arg}`
}
```
像这样，左值的成分是右值成分的子集的赋值规则，被称作逆变。

协变和逆变的准则依据情况不同分而使用，其主要用于令赋值一端满足被赋值一端的承诺。

Typescript 还提供了 `unknown` 与 `never` 类型，象征集合中的全集和空集
```ts
let val5: unknown
console.log(`val = ${val5}, type = ${typeof val5}`)

// 全部合法
val5 = 42
val5 = "Hello"
val5 = { "key": 114 }
console.log(`val = ${val5}, type = ${typeof val5}`)
```

```ts
type Shape = "circle" | "square"
function checkShape(shape: Shape) {
    switch (shape) {
        case "circle":
            console.log("It's circle")
            break
        case "square":
            console.log("It's square")
            break
        default:
            const result: never = shape
            break
    }
}
```

类型关键字 `any` 用来表明该变量上的类型不需要类型检查，编译器不为此报错。当然，对应的赋值也不一定安全。需要注意的是对于未显式指定类型，也并未赋初始值的变量，变量自动归为 `any` 类型。
```ts
let test: any = 10086
const victim: string = test
```

类型关键字 `void` 用于函数的返回值，表明其没有返回值或返回值不重要，其也可以用于显式丢弃返回值。
```ts
function returnAdd1(a: number): number {
    return a + 1
}
void returnAdd1(5)
```

==== Typescript 中的 object, interface 和 class

对象在 TS 中都归属于 object 类型，由于对象内含成员可能不同，故 object 量之间是否可以协变或逆变还要取决其内部成员情况。

Typescript 会在对象赋值后对其成员也进行类型推断，例如
```ts
const obj = {
    color: "red",
    count: 67,
    handler: (val: number) => {
        return val + 1
    }
}

// 悬停鼠标到 obj 后显示推断的成员成分
// const obj: {
//  color: string;
//  count: number;
//  handler: (val: number) => number;
// }
```
所以，`obj` 是一个 `object`，且包含 `color` 和 `count` 两个字段，以及方法 `handler`。

使用 interface 可以指定一类接口，作为对象类型别称，只能接受包含特定成员的 `object` 类。
```ts
interface IObj1 {
    color: string,
    count: number,
    handler: (val: number) => number
}
const instance: IObj1 = obj
```

对于对象，传入字段必须满足接口的承诺，接口中的字段与方法应当实现；同时其字段满足协变原则，其方法参数满足逆变原则，方法返回值满足协变原则。

```ts
interface IObj2 {
    color: string
}
const instance2: IObj2 = obj
// 尽管接口只定义 color，但是 obj 包含 color，满足承诺，且 string 对应类型正确

interface IObj3 {
    color: string,
    alive: boolean
}
const instance3: IObj3 = obj
// 接口定义的 alive 不被满足，这行赋值不通过

interface IObj4 {
    handler: (val: number | string) => number
}
const instance4: IObj4 = obj
// 接口明明接受 number | string，但 obj handler 只接受 number，无法兑现，逆变原则不满足，这行赋值不通过
```

接口之间可以使用 `extends` 关键字互相继承
```ts
interface A {
    x: number;
}

interface B {
    y: string;
}

interface C extends A, B {
    z: boolean;
}
```
此时 `C` 接口承诺具备三个字段 `x` `y` `z`。

接口的继承不允许同名字段之间的类型互相冲突，但对于同名方法而言，多接口继承会被认定为重载
```ts
interface A {
    x: string;
}
interface B {
    x: number;
}
interface E extends A, B {}
// 编译器报错

interface A {
    render(x: string): void;
}
interface B {
    render(x: number): void;
}
interface C extends A, B {}
// C 的 render 具备 +1 重载，两个方法分别接受 string，number
```

使用 `class` 声明类，类中可定义字段、构造函数，方法。运行时会为每个类依照字段和方法设定创建一个原型对象 `ClassName.prototype`。

当使用 `new` 关键字实例化对象时，该对象的字段按照定义被独立创建，同时对象的方法从 `prototype` 中直接提取。

```ts
class Counter {
    count: number = 0
    increase() {
        this.count += 1
    }
}

const a = new Counter();
console.log(typeof Counter.prototype)
console.log(a.increase === Counter.prototype.increase)
```
```sh
object
true
```

对象可以继承其它对象，继承时
```ts
class Counter {
    count: number = 0
    increase() {
        this.count += 1
    }
    reset(): void {
        this.count = 0
    }
}

class AdvancedCounter extends Counter {
    increase(): void {
        this.count += 2
    }
}

const a = new AdvancedCounter();

console.log(a.increase === AdvancedCounter.prototype.increase)
console.log(a.reset === Counter.prototype.reset)
```
实例的方法会按照继承对象的原型链一路查找到最后重载的对象的原型方法。
```sh
true
true
```

使用 `instanceof` 关键字可以查看实例的原型链中是否包含指定类，可用于进行类型守卫
```ts
console.log(a instanceof Counter)
```
```sh
true
```

对象可以实现接口，使用 `implements` 关键字，这在编译期效果体现为对象中需要实现接口对应的方法。

==== Typescript 中的类型别名 type

`type` 可以表明类型别名。类型别名可以作用于基本类型，各类派生类型，与对象类型。可以结合泛型建立类型
```ts
type ID = string | number;
type Point = { x: number; y: number };
type MathOperation = (a: number, b: number) => number;
type Result<T> = { success: boolean; data?: T; error?: string };
```

Typescript 还具备工具类型，其本质是 TypeScript 内置的一系列衍生类型。例如
```ts
type Readonly<T> = { readonly [P in keyof T]: T[P] };
type Partial<T> = { [P in keyof T]?: T[P] };
type Required<T> = { [P in keyof T]-?: T[P]; };
```
`Readonly` 将所有属性设置为只读；`Partial` 设置所有属性为可选；`Required` 设置所有属性为必填。

可以通过 Ctrl + 鼠标 选中工具类型名查看其在 TS declare 文件中的原定义。

=== HTML, CSS 和 Vue.js

HTML 是一种用于创建网页的标记语言，CSS 是一种用于描述网页样式的样式表语言；HTML 定义了网页的结构和内容，而 CSS 则定义了网页的外观和布局。在此基础上，Vue.js 是将 HTML 和 CSS 结合起来的一个流行的 JavaScript/TypeScript 框架，用于构建用户界面和单页应用程序，是 Web 前端开发的主流工具之一。

==== HTML 和 CSS 的基本组织

接下来的文章将介绍笔者认为的 HTML 和 CSS 的基本设计理念、原则和范式，而不具体讨论各类标签和属性的使用细节。

===== HTML 与元素

HTML 本质是一门标记语言，其设计原则是语义化，即通过使用具有特定语义的标签来描述网页的结构和内容，以便于浏览器和搜索引擎能够更好地理解网页的意义，例如对于以下 HTML 代码

```html
<div class="article">
  <h1>这是一个标题</h1>
  <p>这是一个段落。</p>
</div>
```

基于标签 `<h1>` 和 `<p>` 的语义，浏览器能够理解这是一个标题和一个段落，并据此进行适当的渲染。

几乎所有的标签都成对出现#footnote[也有单标签，如 `<br/>`]，每对标签及其内容可以构成一个元素。*一个 HTML 文档总是由若干个元素构成的树状结构。*
```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/logo.png" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>无人船控制平台</title>
  </head>
  <body>
    <div id="app"></div>
    <script type="module" src="/src/main.ts"></script>
  </body>
  <footer>
    <p>无人船控制平台 西北工业大学 航海学院</p>
    <p>Made By half-tree | 2026</p>
  </footer>
</html>
```
上面的 HTML 代码展示了一个基本的 HTML 文档结构，其中 `<html>` 是根元素，包含了 `<head>` 和 `<body>` 两个子元素；`<head>` 元素包含了文档的元数据和链接资源，而 `<body>` 元素则包含了网页的主要内容；此外，`<footer>` 元素用于定义网页的页脚信息。

HTML 包含许多不同类型的元素，以承担其在版式设计中的不同职责，实现不同功能；一般而言，常用的元素可以分为以下几类：

- 页面分区元素

  用于定义网页的不同区域，例如 `<header>`、`<nav>`、`<main>`、`<footer>`

  不同的分区元素具有不同的语义，尤其是浏览器和搜索引擎可以根据这些语义来理解网页的结构和内容，从而进行适当的渲染和索引。

- 内容分区元素

  用于定义内容的不同部分，常用的标签有

    - `<div>`, `<span>`：这些标签创建一个容器，容器中可以布局其他元素，令其共享一块整体空间和样式。这两个标签的不同之处在于前者将创建一个块级元素，而后者将创建一个行内元素；详见后文 CSS 中对应概念的介绍。

    - `<section>`, `<article>`：这些标签用于定义文档中的独立部分，`<section>` 用于定义一个主题相关的内容区域，而 `<article>` 用于定义一个独立的、完整的内容块。

- 文本修饰元素

  用于定义文本的不同部分，常用的标签有 `<h1>`-`<h6>`（标题元素）、`<p>`（段落元素）、`<a>`（链接元素）、`<li>`（列表项元素）；浏览器将根据这些标签的语义来渲染文本，并为文本赋予特定的行为。

- 表单元素

  用于创建交互式表单，常用的标签有 `<form>`（表单元素）、`<input>`（输入元素）、`<button>`（按钮元素）；这些标签允许用户输入数据并提交到服务器进行处理。

- 图片、视频和多媒体

  用于嵌入图片、视频和其他多媒体内容，常用的标签有 `<img>`（图片元素）、`<video>`（视频元素）、`<audio>`（音频元素）；这些标签允许网页展示丰富的媒体内容。

通过合理组织本部分元素，即可构建出具有清晰结构和良好语义的 HTML 文档。

===== CSS 的修饰能力

CSS 使得网页设计者能够通过定义样式规则来控制网页的外观和布局。

尽管大模型已经具有强大的前端代码生成能力，了解基础排版设计也是有帮助的。

====== 行内元素和块级元素

行内元素是无需在排版上转移到下一行，和其它行内元素共享一行并自动换行的元素，如 `<span>` 和 `<a>`；块级元素则是会独占一行的元素，其宽度总是和父容器宽度一致，迫使其他元素换行，例如 `<div>`。

块级元素 `display: block` 可以设置其占用块的大小，使用
```css
.box {
    width: 300px;
    height: 200px;
    min-width: 200px;
    max-width: 100%;
}
```

使用 margin 可以设置外边距，padding 可以设置内边距
```css
.card {
    margin: 20px 15px 20px 15px;  /* 上 右 下 左 */
    padding: 10px 20px;           /* 上下10 左右20 */
}
```

对于行内元素 `display: inline`，元素大小的设置、margin 和 padding 的上下设置部分将被忽略。可以采用将元素设置为 `display: inline-block` 来将元素作为行内元素的同时保留块的特性。

使用 `align` 标签可以对齐元素
```css
.text-with-icon .icon {
    vertical-align: middle;     /* 图标与文字中线对齐 */
}
```

使用 `transform` 标签可以微调元素位置
```css
.icon {
    display: inline-block;
    transform: translateY(2px);   /* 下移 2px */
}
```

使用 `justify-items`，`align-items` 来规定容器内元素的对齐方式
```css
.container {
    display: grid;
    /* 子元素在自己格子内的水平对齐 */
    justify-items: center;    /* start | end | center | stretch(默认) */
    /* 子元素在自己格子内的垂直对齐 */
    align-items: center;      /* start | end | center | stretch(默认) */
}
```

使用 `justify-self`，`align-self` 来规定自己在容器内的对齐方式
```css
.container {
    /* 仅此元素在格子内的水平对齐 */
    justify-self: end;        /* 靠右 */
    align-self: start;        /* 顶部对齐 */
}
```


====== 使用 CSS Grid 进行二维元素排布

CSS Grid 可以将若干个块级元素以表格的形式分区分布到网页的各个部分#footnote[可以进一步参考 https://ruanyifeng.com/blog/2019/03/grid-layout-tutorial.html]

指明一个容器为 `grid` 网格，可以使用
```css
.container {
  display: grid;
  grid-template-columns: 100px 100px 100px;
  grid-template-rows: 100px 100px 100px;
  grid-template-areas: "header header header"
                      "main main sidebar"
                      "footer footer footer";
}
```
使用不同字符指明表格的不同区域。

接下来，为子元素引用区域名来排版
```css
.header  { grid-area: header; }
.main    { grid-area: main; }
.sidebar { grid-area: sidebar; }
.footer  { grid-area: footer; }
```

```html
<div class="container">
    <div class="header">页头</div>
    <div class="main">主内容</div>
    <div class="sidebar">侧栏</div>
    <div class="footer">页脚</div>
</div>
```

====== 使用 Flexbox 对指定子块区域进行排布

Grid 将内容在平面上展开，而具体到 Grid 的一个表格项，若要在一个格子内将元素按照一个方向展开，可以利用 Flexbox 实现。

指明一个容器为 `flex` 类型，该容器被认为为 Flexbox
```css
.flex-container {
    display: flex;
    flex-direction: row;
    flex-wrap: nowrap;
    justify-content: center;
    align-items: center;
}
```

Flexbox 中的元素将按照 `flex-direction` 的方向排列，按照 `flex-wrap` 决定是否换行，并遵守对齐模式。


====== 使用其它修饰符为 UI 添加独特风格和渐入动画

现代大模型已经很擅长生成特定视觉风格的 UI，此处仅记录笔者使用过的特性

- `background`

要构建图片与蒙版，应当使用 `background` 系列标签。
```css
.glass-card {
    background-image:
        linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.6)), /* 半透明遮罩 */
        url("photo.jpg");                                   /* 底图 */
    background-size: cover;
    background-position: center;
}
```

- `color`

要编辑颜色和透明度，采用
```css
.badge {
    background-color: rgba(255, 255, 255, 0.15);
    color: #fff;
}
```

- `border-radius`

圆角
```css
.frosted-panel {
    border-radius: 16px;
}
```

- `box-shadow`

阴影
```css
.frosted-panel {
    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
}
```

- `:hover` `:active`

交互伪类，在交互时触发指定样式
```css
.btn {
    background: linear-gradient(135deg, #667eea, #764ba2);
    transition: all 0.3s ease;
}
.btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(102,126,234,0.5);
    filter: brightness(1.1);
}
.btn:active { transform: translateY(0); }
```

===== HTML 的标准编程接口：DOM

DOM 指代 Document Object Model，即文档对象模型，是 HTML 文档的标准编程接口。

DOM 将 HTML 文档标准化，令如 Javascript 一类的脚本语言能够通过 API 读取和修改文档的结构

```js
document.getElementById('app');
el.textContent = 'hello';
el.setAttribute('class', 'active');
el.appendChild(child);
```

==== Vue.js

Vue.js 是流行的前端 Javascript 框架（也支持 Typescript），其通过响应式设计侦测数据变化，并产出 VNode（一种对于真实 DOM 的轻量表示），通过新旧 VNode 的对比，差分数据将被应用到真实 DOM 上。

Vue.js 项目由 Vue 组件和组织它们的脚本构成。

Vue 组件由 `template` `script` 和 `style` 构成，分别写有带 Vue 模板语法的 HTML、Javascript / Typescript脚本、CSS 样式文件。

===== Vue 组件的组合

