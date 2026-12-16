#import "../../../lib.typ": theorem, definition, example, chapter-style, cetz, arrow, node, cetz-plot
#show: chapter-style

== 数字信号处理

=== LTI 系统

在时间和幅度上连续的信号 $f(t)$ 被称作模拟信号，本系列的其它文章已经介绍了针对此类信号的处理方式，如针对模拟信号工作的各类半导体器件构成的模拟系统、分析模拟系统性质的频域分析方法，等等。

数字信号通过对模拟信号进行采样和量化得来，指的是使用模数转换器将模拟信号进行时域离散化和编码，故其也称作离散时间信号，可以表示为序列 ${x[n]}$，其中 $n$ 是整数。

系统是一种接受输入序列 $x[n]$，并将其通过某种线性变换或运算映射为输出序列 $y[n]$ 的装置，其数学表达式为 $y[n] = T\{x[n]\}$。最常见的系统是线性时不变系统（LTI），其特点是满足线性性和时不变性。

线性性指的是满足可加性和齐次性的系统，当
$
y_1 (n) = T[x_1 (n)], y_2 (n) = T[x_2 (n)]
$

那么对任意常数 $a, b$ 都会满足
$
T[a x_1 (n) + b x_2 (n)] = a y_1 (n) + b y_2 (n)
$

时不变性指的是系统的输出不随时间变化而变化，即系统的性质不随时间变化而变化，当
$
y(n) = T[x(n)]
$

那么对于任意时间延迟 $k$
$
y(n - k) = T[x(n - k)]
$

类似于模拟系统，离散 LTI 系统的零状态响应也可以通过卷积求得，对于冲激响应序列为 $h(n)$ 的系统，$x(n)$ 输入对应的响应为
$
y(n) = x(n) * h(n)
$

离散的卷积定义类似于连续的卷积，有
$
y(n) = sum_(k=-oo)^(oo) x(k) h(n - k)
$
这里的卷积也满足交换律。

离散系统的串并联与连续系统的也类似，当串联时，总体的响应是各个系统之间的卷积；当并联时，总体的响应是各个系统之间的响应之和。

=== 对信号进行采样

模数转换器将模拟信号转换为离散的数码信号，该过程是一种开关操作，开关控制信号可以被看作是无限的单位冲激序列，当采样间隔为 $T$ 时有
$
x_s (t) = x(t) sum_(n=-oo)^(oo) delta(t - n T)
$
其中 $delta(t)$ 是单位冲激函数。

采样过后，$x_s (t)$ 仅在 $n T$ 上有值，实现了信号的离散化，采样过后的信号损失了其内容吗？可以分析信号的频谱。

分析周期采样序列 $s(t)$ 的频谱，将 $s(t) = sum_(n=-oo)^(oo) delta(t - n T)$ 展开为傅里叶级数

$
  s(t) = sum_(n=-oo)^(oo) c_n e^(j n omega_s t), quad
  c_n = 1/T integral_(-T/2)^(T/2) sum_(n=-oo)^(oo) delta(t - n T) e^(-j n omega_s t) d t
$

在 $c_n$ 的积分式中，仅当 $t = 0$ 时，$delta(t - n T)$ 有非零值，所以

$
  c_n = 1/T dot e^(- j n omega_s dot 0) = 1/T
$

所以 $s(t)$ 的傅里叶级数展开式为 $s(t) = 1/T sum_(n=-oo)^(oo) e^(j n omega_s t)$，据此得出其傅里叶变换为下式，其中 $w_s = (2 pi) / T$

$
  S(j omega) = omega_s sum_(n=-oo)^(oo) delta(omega - n omega_s)
$

时域相乘，频域卷积，所以 $x_s(t)$ 的频谱为 $X_s(j omega) = 1/(2pi) X(j omega) * S(j omega)$，即
$
X_s (j omega) = 1/T_s sum_(n=-oo)^(oo) X[j (omega - n omega_s)]
$

采样后得到的信号频谱是原信号频谱的周期重复，周期为 $omega_s$，所以采样后的信号频谱可以保留原信号的频谱信息。

但是，当采样频率 $omega_s$ 不足信号最大频率 $omega_m$ 的两倍，即 $omega_s < 2 omega_m$，那么 $X_s (j omega)$ 会发生混叠，即两个相邻的原信号频谱会重叠在一起，导致频谱不再能被分辨，这就是奈奎斯特第一采样定理。

=== 数字频率与周期序列

对周期信号进行一定频率#footnote[当模拟频率与采样频率之比 $f/f_s$ 为有理数时，采样得到的序列是周期序列。]下的抽样时，得到的序列也将是周期序列，具体而言，当序列满足
$
x(n) = x(n + l N)
$
序列是周期序列。

定义数字频率为
$
omega = (2pi) / N
$

对于模拟余弦信号 $x(t) = cos(Omega t) = cos(2 pi f t)$ 而言，当以 $T$ 为采样间隔进行采样，那么 $x(n) = cos(2 pi f T n)$，该系统的数字频率为 $omega = 2 pi f T$。

=== 使用插值函数恢复信号

上文指出信号的频谱在采样后会发生 $omega_s$ 的周期重复，所以为了从采样信号中恢复原信号，应当将重复的频谱消除，仅保留 $[-omega_s/2, omega_s/2]$ 之间的部分，以符合原信号的频谱。

这意味着将原信号通过理想低通滤波器 $H(j omega)$，其中
$
H(j omega) = cases(
  T"," quad -omega_s/2 <= omega <= omega_s/2,
  0"," quad "others"
)
$
增益因子 $T$ 是为了补偿 $X_s$ 中的 $1/T$。

矩形窗函数的傅里叶反变换是采样函数，所以
$
h(t) = "Sa"(pi/T t)
$

所以滤波器的输出是原来的冲激信号卷积该采样函数，推导有
$
y(t) = x(t) * h(t) = "Sa"(pi/T t) * sum_(k = -oo)^(oo) x_a (k T) delta(t - k T) \
= sum_(k = -oo)^(oo) x_a (k T) "Sa"(pi/T (t - k T))
$

所以，对序列信号 $x_a (k T)$ 的每个离散点都扩张为一个对应幅度的采样函数 $"Sa"(pi/T (t - k T))$，然后将它们相加，即可还原出原本的连续模拟信号 $f(t)$。

上式中用于恢复的采样函数被称为内插函数，定义为
$
phi_k (t) = "Sa"(pi/T (t - k T))
$

=== 回顾傅里叶变换

上文所述的频谱分析方法是连续的，有无限多个频点，无法用计算机计算和储存，所以需要将其离散化。除了离散化频谱以外，还要尽可能能够保证离散化频谱仍然能够还原时域序列。这就应当引出新的离散频谱分析工具。

==== 傅里叶变换的性质

首先回顾连续谱傅里叶变换
$
H(j omega) = integral_(-oo)^(oo) h(t) e^(-j omega t) d t
$

对于信号 $h(t)$ 而言，其可以表示为若干个复指数函数的叠加，因为复指数函数是一组完备正交基，而且任何连续函数都能被有限项三角多项式一致逼近到任意精度#footnote[Weierstrass 收敛定理]，所以实际上任意函数信号可以被表示为复指数函数级数的和#footnote[严格来说，对于周期信号，这个说法成立；对于非周期信号，一般而言该函数信号应该是被表示为若干复指数函数与密度函数乘积的积分。]。

$
h(t) = sum_(k = -oo)^(oo) A_k e^(j (omega_k t + phi_k))
$

不同形状的函数，其复指数函数的组成频率 $omega_k$ 不同，不同频率分量的幅度 $A_k$ 和相位 $phi_k$ 也不相同。大体上，若函数变动得越快，变动得越强，高频率分量的复指数函数就越多，幅值越大；反之则是低频率分量的更显著。

为了体现函数所谓“振动”的频率性质，描述这些复指数函数分布的就是 $H(j omega)$，也称作信号的频谱，代入分量 $e^(j(omega + Delta omega) t)$ 到积分式中，假定信号有限长在 $[-T/2, T/2]$，则有
$
integral_(-T/2)^(T/2) e^(j(omega + Delta omega) t) dot e^(-j omega t) d t = integral_(-T/2)^(T/2) e^(j Delta omega t) d t = T "Sa"((Delta omega T) / 2)
$

可以发现，当 $Delta omega = 0$ 时，积分值最大，为 $T$，而当 $Delta omega$ 增大时，积分值迅速减小。所以，$H(j omega)$ 实际反映函数中与 $e^(j omega t)$ 相同频率的分量的“共振”强度，强度越强对应频率复指数函数就越显著。

另外，对于无限长周期信号，当 $T -> +oo$，所有 $Delta omega != 0$ 的积分值都为 $0$，这是由于正交性。而对于 $Delta omega = 0$ 的情况，周期信号复指数分量的积分值为 $+oo$，所以 $H(j omega)$ 实际上是一个冲激函数，冲激函数的强度恰好为该项复指数函数的幅度的 $2pi$ 倍。

综上所述，频谱 $H(j omega)$ 反映了信号中各频率分量的强度，强度越大，对应频率的分量就越显著。

==== 傅里叶级数的性质

傅里叶级数是周期函数傅里叶变换的特殊变式。总的来说，对于周期为 $T$ 的函数 $f(t)$，其可以被表达为以下无穷级数

$
x(t) = sum_(n=-oo)^(+oo) c_n e^(j omega n T), \ c_n = 1/T integral_(-T/2)^(T/2) x(t) e^(-j omega n T) d t
$

这是因为可以将 $x(t)$ 表示为其一个周期内的截断部分 $x_T (t)$ 的无限平移
$
x(t) = sum_(n=-oo)^(+oo) x_T (t) * delta(t - n T)
$

时域卷积相当于频域乘积，所以
$
  X(j omega) = X_T (j omega) (2pi)/T sum_(n=-oo)^(+oo) delta(omega - n (2pi)/T)
$

将其带入傅里叶反变换的表达式 $x(t) = 1/(2pi) integral_(-oo)^(+oo) X(j omega) e^(j omega t) d omega$，所以有
$
x(t) = 1/T sum_(n=-oo)^(+oo) X_T (j omega) e^(j omega t) delta(omega - n (2pi)/T) d omega
$

由于仅当 $omega = n (2pi)/T$ 时，冲激函数才有非零值，所以有
$
x(t) = sum_(n=-oo)^(+oo) 1/T X_T (j n (2pi)/T) e^(j n (2pi)/T t) = sum_(n=-oo)^(+oo) c_n e^(j n (2pi)/T t)
$

所以，周期函数的傅里叶级数展开式为 $x(t) = sum_(n=-oo)^(+oo) c_n e^(j n (2pi)/T t)$，其中 $c_n$ 为其傅里叶系数。可以看出，傅里叶级数是傅里叶变换的一种特殊情况。

=== 离散时间傅里叶变换

数字信号在时间上不连续，表现为采样冲激序列，相较于连续谱，其具备频谱重复的性质，具体而言，对于离散信号
$
x_s (t) = sum_(n=-oo)^(+oo) x[n] delta(t - n T)
$

根据前文取傅里叶级数，取拉普拉斯变换
$
X_s (j omega) = 1/T_s sum_(n=-oo)^(oo) X[s - j n omega_s]
$

采样使 $X_a(s)$ 沿虚轴方向以间隔 $j omega_s$ 无限次复制并叠加，称为周期延拓。可以看出，延拓沿着虚轴方向重复，每隔长度 $omega_s$，即 $(2pi) / T$ 重复一段。


对于离散信号 $x_s (t)$，由于其不连续性可以将其化为序列 $x[n]$，其中 $x[n] = x_s(n T)$，可以对该序列进行 Z 变换，将信号表示在 Z 平面上，然后有
$
X(z) = sum_(n=-oo)^(+oo) x[n] z^(-n)
$

也可以对该序列取 Laplace 变换，也有
$
X_s (s) = sum_(n=-oo)^(+oo) x[n] e^(-s n T)
$

两个表达式及其相似，实际上，可以通过以下复平面变换来映射信号的 S 平面到 Z 平面
$
X_s (s) = X(z) |_(z = e^(s T))
$

该变换卷曲 $s = alpha + j omega$ 为半径为 $e^a$，圆心位于原点的圆，圆每卷曲 $(2 pi) / T$ 的范围旋转一圈。特别的，虚轴将会被卷曲到单位圆上。

可以看出，变换得到的 Z 平面，每个复点对应无穷多个相距 $(2 pi) / T$ 的 S 平面复点。


若正好取 Z 变换的单位圆 $z = e^(j omega)$，那么 Z 变换表达式化为
$
X(e^(j omega)) = sum_(n=-oo)^(oo) x(n) e^(-j omega n)
$

就称 $X(e^(j omega))$ 是序列 $x[n]$ 的 DTFT，即离散时间傅里叶变换，其特点是以 $2 pi$ 为周期，其 $omega in [-pi, pi]$ 的区间正好对应单位圆上环绕一周，对应的是采样信号原模拟信号 $[-pi/T, pi/T]$ 的频谱乘上系数 $1/T$。

单位圆上最右点 $z = 1$ 对应 $Omega = 0$ 频点，而最左点 $z = -1$ 对应 $Omega = pi/T$ 频点。

DTFT 有以下常用性质

- 时移
$
x(n - n_0) => X(e^(j omega)) e^(-j omega n_0)
$

- 频移
$
e^(j omega_0 n) x(n) => X(e^(j(omega - omega_0)))
$

- 共轭
$
x^* (n) => X^* (e^(-j omega))
$

- 翻转
$
x(-n) => X(e^(-j omega))
$

对于 Z 变换而言，要实现的系统是因果系统时，那么 ROC 是向外延申的圆环。要实现的系统是稳定系统时，ROC 必须包含单位圆，所以系统的所有极点应当在单位圆内。

=== 使用信号流图表示 LTI 系统

LTI 系统可以表示为差分方程，差分方程可以化为
$
y(n) = sum_(k=1)^N a_k y(n - k) + sum_(r=0)^M b_r x(n - r)
$

如果 $exists a_k != 0$，那么系统当前的输出取决于先前时刻的输出，单位冲激响应无限长，这类系统被称作无限冲激响应系统（IIR）；若 $forall a_k = 0$，则系统当前的输出只取决于输入，单位冲激响应有限长，这类系统被称作有限冲激响应系统（FIR）。

进行方程移项并执行 Z 变换，有
$
H(z) = (sum_(r=0)^M b_r z^(-r)) / (1 - sum_(k=1)^N a_k z^(-k))
$

可以用信号流图表示 IIR 系统，最常见的表示方式为直接 II 型流图，形式为

#align(center)[
  #cetz.canvas({
    import cetz.draw: *

    set-style(stroke: 0.8pt)

    arrow((0, 0), (2, 0), label: $x[n]$, arrowhead: "mid", label-offset: 0.4)
    node((2, 0))
    arrow((2, 0), (4, 0), arrowhead: "mid")
    node((4, 0))
    arrow((4, 0), (6, 0), label: $b_0$, arrowhead: "mid", label-offset: 0.4)
    node((6, 0))
    arrow((6, 0), (8, 0), label: $y[n]$, arrowhead: "mid", label-offset: 0.4)

    for i in range(0, 3) {
      arrow((2, (i + 1) * (-1.5)), (2, i * (-1.5)), arrowhead: "mid")
      arrow((4, i * (-1.5)), (4, (i + 1) * (-1.5)), label: $z^(-1)$, arrowhead: "mid", label-offset: 0.4)
      arrow((6, (i + 1) * (-1.5)), (6, i * (-1.5)), arrowhead: "mid")

      node((2, (i + 1) * (-1.5)))
      arrow((4, (i + 1) * (-1.5)), (2, (i + 1) * (-1.5)), label: $a_#i$, arrowhead: "mid", label-offset: -0.4)
      node((4, (i + 1) * (-1.5)))
      arrow((4, (i + 1) * (-1.5)), (6, (i + 1) * (-1.5)), label: $b_#i$, arrowhead: "mid", label-offset: 0.4)
      node((6, (i + 1) * (-1.5)))
    }

    content((4, -5), $...$)
  })
]

梅森公式指出系统的增益 $P = frac(sum_(k=1)^n P_k Delta_k, Delta)$，系统的环路由各个左边框框组成，通路可以依次通出右边支路，总的来说系统对应增益为上式。

可以串联或并联多个直接 II 型系统表示更高阶数的系统，串联和并联对应的系统增益表达式为
$
H(z) = H_1 (z) dot H_2 (z) quad "（串联）" \
H(z) = H_1 (z) + H_2 (z) quad "（并联）"
$

如果去除回环回路，可以表示 FIR 系统如下

#align(center)[
  #cetz.canvas({
    import cetz.draw: *

    set-style(stroke: 0.8pt)

    arrow((0, 0), (2, 0), label: $x[n]$, arrowhead: "mid", label-offset: 0.4)
    node((2, 0))
    arrow((2, 0), (5, 0), label: $beta_0$, arrowhead: "mid", label-offset: 0.4)
    node((5, 0))
    arrow((5, 0), (7, 0), label: $y[n]$, arrowhead: "mid", label-offset: 0.4)

    for i in range(0, 3) {
      arrow((2, i * (-1.2)), (2, (i + 1) * (-1.2)), label: $z^(-1)$, arrowhead: "mid", label-offset: 0.4)
      arrow((5, (i + 1) * (-1.2)), (5, i * (-1.2)), arrowhead: "mid")

      let index = i + 1
      node((2, (i + 1) * (-1.2)))
      arrow((2, (i + 1) * (-1.2)), (5, (i + 1) * (-1.2)), label: $beta_(#index)$, arrowhead: "mid", label-offset: 0.4)
      node((5, (i + 1) * (-1.2)))
    }
    content((3.5, -4), $...$)
  })
]

此时系统增益表示为
$
P = beta_0 + beta_1 z^(-1) + beta_2 z^(-2)+ ...
$

=== 离散傅里叶变换

DTFT 将离散序列频率信息发射到 Z 面单位圆上，单位圆数据是连续的，要令计算机能储存需要将其离散化，DFT 技术，即离散傅里叶变换，在单位圆上设置采样点，将频域信息也化为离散序列。

DFT 表达式为
$
X_N [k] = sum_(n=-oo)^(+oo) x(n) e^(-j (2pi)/N k n), quad k in [0, N)
$
在单位圆上以 $2pi / N$ 为间隔采样，采取 N 个频点，表示整个单位圆，得到长为 $N$ 的频谱序列 $X[k]$。

DFT 的离散序列 $X_N[k]$ 相较于完整的单位圆，丢失了信息吗？这取决于 DFT 离散频谱是否能够恢复原序列，定义反变换 IDFT，观察 $X_N [k]$ 在表达式中的表现
$
x(n) = & [1/N sum_(k=-oo)^(+oo) X_N (k) e^(j (2pi)/N k n)] \
       & [1/N sum_(k=0)^(N - 1) X_N (k) e^(j (2pi)/N k n)] R_N (n) \
       & [1/N sum_(k=-oo)^(+oo) [sum_(m=-oo)^(+oo) x(m) e^(-j (2pi)/N k n)] e^(j (2pi)/N k n)] \
       & "（仅当 m - n = rN 时有值）" \
       & [sum_(r=-oo)^(+oo) x(n + r N)] R_N (n)
$

答案是离散频点序列可以还原最高长度为 $N$ 的时域序列。所以，针对长为 $N$ 的原序列 $x(n)$，至少在单位圆上取 $N$ 个点，即可获取不丢失信息的离散频点序列。

#align(center)[
  #cetz.canvas({
    import cetz.draw: *

    set-style(axes: (stroke: .5pt, tick: (stroke: .5pt)), legend: (stroke: none, orientation: ttb, item: (spacing: .3), scale: 80%))

    // 以 2 pi 为周期的三角波，在 [-pi, pi] 内
    // f(t) = cases(1 - abs(theta) * 4 / (3 pi)  theta in (-3 pi / 4, 3 pi / 4), 0  others)
    let tri(t) = {
      let theta = t - 2 * calc.pi * calc.floor((t + calc.pi) / (2 * calc.pi))
      if calc.abs(theta) < 3 * calc.pi / 4 { 1 - calc.abs(theta) * 4 / (3 * calc.pi) } else { 0 }
    }

    let xs = range(0, 8).map(k => k * 2 * calc.pi / 8)
    let dft = xs.map(x => (x, tri(x)))

    cetz-plot.plot.plot(size: (10, 5), x-tick-step: calc.pi, x-format: cetz-plot.plot.formats.multiple-of, y-tick-step: 1, y-min: -0.5, y-max: 1.5, legend: "inner-north", {
      // 制造 DTFT 图像
      // sample-at 在指定点额外采样获得尖锐的转折
      cetz-plot.plot.add(tri, domain: (-calc.pi, 3 * calc.pi), sample-at: (-calc.pi, -3 * calc.pi / 4, 0, 3 * calc.pi / 4, 5 * calc.pi / 4, 2 * calc.pi, 3 * calc.pi), label: [$"DTFT" X(e^(j omega))$], style: (stroke: 1pt + blue))

      // annotate 在图像上指定某点，然后将绘制坐标系的原点转到那里
      // 绘制表值直线
      cetz-plot.plot.annotate({
        for (x, y) in dft {
          if y > 0 { line((x, 0), (x, y), stroke: 1pt + red) }
        }
      })

      // DFT 采样点处的圆点
      cetz-plot.plot.add(dft, mark: "o", mark-size: .2, style: (stroke: none), mark-style: (fill: red), label: [$"DFT" X[k]$])
    })
  })
]

DFT 同样具备移位性质，卷积性质，这些性质具备循环特性
$
e^(-j (2pi)/N l n) x[n] <=> X_N[k + l]
$
其中，$k + l$ 对 $N$ 取模。

$
x[n] convolve.o y[n] <=> X[k] dot Y[k]
$
其中 $convolve.o$ 表示循环卷积，即计算 $N$ 次卷积，依次取 $N$ 对加和等于 $n$ 的下标，超出范围的下标对 $N$ 取余。

特别的，还有对称性
$
x^* [n] <=> X^* [N - k]
$

Parseval 定理同样也适用，离散频谱对时间序列能量守恒
$
sum_(n=0)^(N-1) abs(x[n])^2 = 1/N sum_(k=0)^(N-1) abs(X[k])^2
$

谈及离散频谱，还有较为重要的一点为离散频谱的频率分辨率，先前提及 DTFT 一周对应频域 $(2pi) / T$ 的范围，所以整周的频率范围对应采样频率 $[-f_s /2, f_s /2]$，将其分出 $N$ 个采样点，意味着其频率分辨率为 $f_s / N$，若原信号有两个频率间隔小于该分辨率的信息，那么频谱无法分辨这两个频率。

提高 DFT 点数 $M > N$，可以令 DFT 包络更平滑，但是不能观察到显著的低于频率分辨率的两个独立峰。

=== 快速傅里叶变换算法

快速傅里叶变换，即 FFT，可以在 $O(N log N)$ 的算法复杂度下计算 $N$ 点 $x[n]$ 的 $N$ 点频谱 $X[k]$，经典算法需要 $N$ 是 $2$ 的幂。

规定一种简写写法
$
W_N^k = e^(-j (2pi)/N k); quad W_N^(k n) = e^(-j (2pi)/N k n);
$

所以频谱写作
$
Y[k] = x[0] W_N^(0 k) + x[1] W_N^(1 k) + x[2] W_N^(2 k) + ... + x[N - 1] W_N^((N - 1) k)
$

如果将奇序列和偶序列分开写，那么将会有
$
Y_e [k] = x[0] W_N^(0 k) + x[2] W_N^(2 k) + x[4] W_N^(4 k) + ... + x[N - 2] W_N^((N - 2) k) \
Y_o [k] = x[1] W_N^(0 k) + x[3] W_N^(2 k) + x[5] W_N^(4 k) + ... + x[N - 1] W_N^((N - 2) k) \
Y[k] = Y_e [k] + Y_o [k] dot W_N^k
$

特别的，对于 $N/2$ 的偏移，所有项都具备 $k pi$ 的偏移量，特别的，对于奇数，这相当于 $pi$ 的偏移，所以
$
Y[k + N/2] = Y_e [k] - Y_o [k] dot W_N^k
$

由于可以将 $W_N^(n k)$ 上下同除，改写为 $N/2$ 的形式，所以可以改写
$
Y_e [k] = x[0] W_(N/2)^(0 k) + x[2] W_(N/2)^(1 k) + x[4] W_(N/2)^(2 k) + ... + x[N - 2] W_(N/2)^((N/2 - 1) k) \
Y_o [k] = x[1] W_(N/2)^(0 k) + x[3] W_(N/2)^(1 k) + x[5] W_(N/2)^(2 k) + ... + x[N - 1] W_(N/2)^((N/2 - 1) k)
$

所以 $Y_e$ 和 $Y_o$ 实际上是 $x[i], i = 0, 2, 4, ..., N - 2$ 和 $x[i], i = 1, 3, 5, ..., N - 1$ 两个长为 $N/2$ 的序列的 DFT 结果。

所以原序列的 DFT 结果改写为两个长度分半的 DFT 序列的结果
$
Y[k] = Y_e [k] + Y_o [k] dot W_N^k \
Y[k + N/2] = Y_e [k] - Y_o [k] dot W_N^k
$

定义蝶形运算符，蝶形运算符接受上下两个输入，将上方/下方输出作为两者之和/差，输入输出演示如下

#align(center)[
  #cetz.canvas({
    import cetz.draw: *
    let cross = (y_up, y_low, x_start, len, gain_in: none, gain_out: none) => {
      node((x_start + len/2, (y_up + y_low)/2))

      arrow(((x_start, y_up)), (x_start + len/4, y_up), arrowhead: "mid", label-offset: 0.4)
      arrow(((x_start, y_low)), (x_start + len/4, y_low), arrowhead: "mid", label-offset: 0.4, label: gain_in)

      line((x_start + len/4, y_up), (x_start + len*3/4, y_low))
      line((x_start + len/4, y_low), (x_start + len*3/4, y_up))

      arrow(((x_start + len*3/4, y_up)), (x_start + len, y_up), arrowhead: "end", label-offset: 0.4)
      arrow(((x_start + len*3/4, y_low)), (x_start + len, y_low), arrowhead: "end", label-offset: 0.4, label: gain_out)
    }
    cross(0, -2, 0, 3, gain_in: $C$)

    content((-0.5, 0), $A$, anchor: "east")
    content((-0.5, -2), $B$, anchor: "east")

    content((3.5, 0), $A + B C$, anchor: "west")
    content((3.5, -2), $A - B C$, anchor: "west")
  })
]

使用蝶形运算符可以表示 FFT 运算中的具体过程

#align(center)[
#figure(caption: "FFT 按时域抽取蝶形运算流程图")[
  #cetz.canvas({
    import cetz.draw: *
    let cross = (y_up, y_low, x_start, len, gain_in: none, gain_out: none) => {
      node((x_start + len/2, (y_up + y_low)/2))

      arrow(((x_start, y_up)), (x_start + len/4, y_up), arrowhead: "mid", label-offset: 0.4)
      arrow(((x_start, y_low)), (x_start + len/4, y_low), arrowhead: "mid", label-offset: 0.4, label: gain_in)

      line((x_start + len/4, y_up), (x_start + len*3/4, y_low))
      line((x_start + len/4, y_low), (x_start + len*3/4, y_up))

      arrow(((x_start + len*3/4, y_up)), (x_start + len, y_up), arrowhead: "end", label-offset: 0.4)
      arrow(((x_start + len*3/4, y_low)), (x_start + len, y_low), arrowhead: "end", label-offset: 0.4, label: gain_out)
    }

    // 频点
    for i in range(0, 8) {
      content((0, -i), $X[#i]$)
    }

    // 第一轮交叉
    for i in range(0, 4) {
      cross(-i, -i - 4, -4, 3.5, gain_in: $W_N^(#i)$)
    }

    // 第一轮偶序列
    for i in range(0, 4) {
      content((-4.5, -i), $X_e [#i]$)
    }
    // 第一轮奇序列
    for i in range(0, 4) {
      content((-4.5, -i - 4), $X_o [#i]$)
    }

    // 第二轮交叉
    for i in range(0, 2) {
      cross(-i, -i - 2, -8.45, 3.5, gain_in: $W_(N/2)^(#i)$)
    }
    for i in range(0, 2) {
      cross(-i - 4, -i - 6, -8.45, 3.5, gain_in: $W_(N/2)^(#i)$)
    }

    // 第二轮奇偶序列
    for i in range(0, 2) {
      content((-9, -i), $X_"ee" [#i]$)
    }
    for i in range(0, 2) {
      content((-9, -i - 2), $X_"eo" [#i]$)
    }
    for i in range(0, 2) {
      content((-9, -i - 4), $X_"oe" [#i]$)
    }
    for i in range(0, 2) {
      content((-9, -i - 6), $X_"oo" [#i]$)
    }

    // 第三轮交叉
    cross(0, -1, -13, 3.5, gain_in: $W_(N/4)^(0)$)
    cross(-2, -3, -13, 3.5, gain_in: $W_(N/4)^(0)$)
    cross(-4, -5, -13, 3.5, gain_in: $W_(N/4)^(0)$)
    cross(-6, -7, -13, 3.5, gain_in: $W_(N/4)^(0)$)

    // 输入序列
    let input_indexs = (0, 4, 2, 6, 1, 5, 3, 7)
    for i in range(0, 8) {
      let index = input_indexs.at(i)
      content((-13.5, -i), $x[#index]$)
    }
  })
]
]

可以发现输入序列的时域下标不是顺序的，在 $N = 8$ 是为 $[0, 4, 2, 6, 1, 5, 3, 7]$，是因为取偶/奇多次分取打乱了原顺序。要推演原时域元素所在的新下标，可以使用位倒序法。

位倒序法通过观察二进制数位判断其每次会被分到奇序列还是偶序列。对于原本的 $x[6]$ 而言，其二进制表达为 $6 = (110)_"binary"$

观察其最低位为 0，所以该数作为偶数，被分配到偶序列，偶序列必定位于前半部分，所以其真实下标的头位为 0；

被分配到新序列将将其下标除 2，所以其在新的 $N/2$ 序列中下标为原二进制数右移一位，为 $(11)_"binary"$，此时最低位为 1，被分配到奇序列，奇序列必定位于该子序列的后半部分，所以其真实下标的第二位为 1 ...

以此类推，输入下标是原下标的位倒序，为 $(011)_"binary" = 3$，所以 $x[6]$ 在下标为 3 的位置。

#line(length: 100%)

除了从时域抽取，还可以从频域抽取，使用类似的策略可以得到表达式
$
X[k] = sum_(n=0)^(N/2-1) [x[n] + (-1)^k x[n + N/2]] W_N^(n k)
$

可以将 DFT 拆分成两个长度为 $N/2$ 的 DFT，两个 DFT 分别对 $x[n] + x(n + N/2)$ 和 $x[n] - x(n + N/2) dot W_N^n$ 进行 DFT 运算。

使用蝶形运算符也可以表示此种 FFT 运算中的具体过程

#align(center)[
#figure(caption: "FFT 按频域抽取蝶形运算流程图")[
  #cetz.canvas({
    import cetz.draw: *
    let cross = (y_up, y_low, x_start, len, gain_in: none, gain_out: none) => {
      node((x_start + len/2, (y_up + y_low)/2))

      arrow(((x_start, y_up)), (x_start + len/4, y_up), arrowhead: "mid", label-offset: 0.4)
      arrow(((x_start, y_low)), (x_start + len/4, y_low), arrowhead: "mid", label-offset: 0.4, label: gain_in)

      line((x_start + len/4, y_up), (x_start + len*3/4, y_low))
      line((x_start + len/4, y_low), (x_start + len*3/4, y_up))

      arrow(((x_start + len*3/4, y_up)), (x_start + len, y_up), arrowhead: "end", label-offset: 0.4)
      arrow(((x_start + len*3/4, y_low)), (x_start + len, y_low), arrowhead: "end", label-offset: 0.4, label: gain_out)
    }

    // 输入序列，时域下标顺序排列
    for i in range(0, 8) {
      content((-13.5, -i), $x[#i]$)
    }

    // 第一轮交叉，W 标注在下方输出支路上
    for i in range(0, 4) {
      cross(-i, -i - 4, -13, 3.5, gain_out: $W_N^(#i)$)
    }

    // 第一轮和序列，为 x[n] + x[n + N/2]
    for i in range(0, 4) {
      content((-9.05, -i), $x_"+" [#i]$)
    }
    // 第一轮差序列，为 (x[n] - x[n + N/2]) W_N^n
    for i in range(0, 4) {
      content((-9.05, -i - 4), $x_"-" [#i]$)
    }

    // 第二轮交叉
    for i in range(0, 2) {
      cross(-i, -i - 2, -8.6, 3.5, gain_out: $W_(N/2)^(#i)$)
    }
    for i in range(0, 2) {
      cross(-i - 4, -i - 6, -8.6, 3.5, gain_out: $W_(N/2)^(#i)$)
    }

    // 第二轮和差序列，下标两个符号依次记录第一轮、第二轮取和还是取差
    for i in range(0, 2) {
      content((-4.55, -i), $x_"++" [#i]$)
    }
    for i in range(0, 2) {
      content((-4.55, -i - 2), $x_"+-" [#i]$)
    }
    for i in range(0, 2) {
      content((-4.55, -i - 4), $x_"-+" [#i]$)
    }
    for i in range(0, 2) {
      content((-4.55, -i - 6), $x_"--" [#i]$)
    }

    // 第三轮交叉
    cross(0, -1, -4, 3.5, gain_out: $W_(N/4)^(0)$)
    cross(-2, -3, -4, 3.5, gain_out: $W_(N/4)^(0)$)
    cross(-4, -5, -4, 3.5, gain_out: $W_(N/4)^(0)$)
    cross(-6, -7, -4, 3.5, gain_out: $W_(N/4)^(0)$)

    // 频点，频域下标为位倒序
    let output_indexs = (0, 4, 2, 6, 1, 5, 3, 7)
    for i in range(0, 8) {
      let index = output_indexs.at(i)
      content((0, -i), $X[#index]$)
    }
  })
]
]

=== 实序列的 DFT 性质

当输入信号 $x[n]$ 是实序列时（大部分应用场景都是），实序列的频谱是对称共轭的，因为前文提到过 DFT 的性质
$
x^* [n] <=> X^* [N - k]
$

当且仅当 $x[n] = x^* [n]$，有
$
X[k] = X^* [N - k]
$

这使得实序列具备共轭对称性，即频点 $[N/2, N - 1]$ 相较于 $[0, N/2 - 1]$ 不包含任何新信息。

利用这点，实际上可以通过合理设计算法，令一次 $N$ 点的 FFT 运算同时处理两个 $N$ 点实序列。假设 $x_1 [n]$ 和 $x_2 [n]$ 是两个实序列，那么可以构造 $x[n] = x_1 [n] + j x_2 [n]$。

所以，能够得到
$
X[k] = X_1 [k] + j X_2 [k] \
X[N - k] = X_1^* [k] + j X_2^* [k] \
X^* [N - k] = X_1 [k] - j X_2 [k]
$

可以通过代换得到
$
X_1 [k] = (X[k] + X^*[N - k]) / 2 \
X_2 [k] = (X[k] - X^*[N - k]) / (2j)
$

所以，仅需一次 FFT 即可处理两个实序列，这可以实现计算加速。

=== 设计数字滤波器

当设计数字滤波器时，希望某些指定的数字频率范围分量通过，而其它某些指定的部分衰减。同时还希望过渡带尽可能陡峭，幅频响应尽可能平稳，非线性相位特性尽可能小。

==== 设计 IIR 数字滤波器

IIR 数字滤波器可以通过将模拟系统转化为数字系统，同时保持其极点特性不变来规定信号通行情况。

===== Butterworth 模拟滤波器

模拟滤波器中的 Butterworth 滤波器的传输因子为
$
abs(H(j omega))^2 = frac(1, 1 + (omega / omega_c)^(2N))
$

设计得当的二阶系统可以表现为 Butterworth 滤波器，例如以下模拟电路系统
#figure(image("images/有源运放Butterworth滤波器示意图.png", width: 95%),
  caption: [
    由有源运放构建的 Butterworth 低通滤波器
  ]
)

设反馈电容为 $C_1$，输入滤波电容为 $C_2$，电阻阻值为 $R$，可以列写系统的方程为
$
R^2 C_1 C_2 frac(d^2 u_o, d t^2) + 2 R C_2 frac(d u_o, d t) + u_o = u_i
$

特别的，该系统中 $C_1 = 2C_2$，代入系统传输函数表现为
$
H(s) = 1 / (R^2 C_1 C_2 s^2 + 2 R C_2 s + 1) \
abs(H(j omega))^2 = 1 / (1 + 2R^2 C_2 (2C_2 - C_1) omega^2 + R^4 C_1^2 C_2^2 omega^4) = 1 / (1 + R^4 C_1^2 C_2^2 omega^4)
$

所以等效传输函数
$
abs(H(j omega))^2 = frac(1, 1 + (omega / (R sqrt(C_1 C_2))^(-1) )^4)
$

代入 $R = 112.5, C_1 = 2 times 10^(-6), C_2 = 10^(-6)$，有

#align(center)[
  #cetz.canvas({
    import cetz.draw: *

    set-style(axes: (stroke: .5pt, tick: (stroke: .5pt)), legend: (stroke: none, orientation: ttb, item: (spacing: .3), scale: 80%))

    let resistor = 112.5
    let capacitor_1 = 2e-6
    let capacitor_2 = 1e-6

    let butterworth = (omega) => 1 / (1 + calc.pow(resistor, 4) * calc.pow(capacitor_1, 2) * calc.pow(capacitor_2, 2) * calc.pow(omega, 4))

    let omega_c = 1 / (resistor * calc.sqrt(capacitor_1 * capacitor_2))

    let butterworth_attenuate_dB = (omega) => 10 * calc.log(butterworth(omega), base: 10)

    cetz-plot.plot.plot(size: (10, 5), legend: "inner-south-west",
      x-mode: "log", x-tick-step: none,
      x-ticks: ((100, $10^2$), (1000, $10^3$), (10000, $10^4$), (100000, $10^5$)),
      x-min: 100, x-max: 100000, x-label: [$omega ("rad/s")$],
      y-tick-step: 10, y-min: -50, y-max: 5, y-label: [$"dB"$],
      {

      cetz-plot.plot.add((t) => (calc.pow(10, t), butterworth_attenuate_dB(calc.pow(10, t))),
        domain: (2, 5), label: [$20 "lg" abs(H(j omega))$], style: (stroke: 1pt + blue))

      cetz-plot.plot.add(((omega_c, butterworth_attenuate_dB(omega_c)),),
        mark: "o", mark-size: .2, style: (stroke: none), mark-style: (fill: red))

      cetz-plot.plot.annotate(resize: false, {
        let dash-style = (dash: "dashed", paint: red, thickness: .6pt)
        line((omega_c, -50), (omega_c, 5), stroke: dash-style)
        line((100, butterworth_attenuate_dB(omega_c)), (omega_c, butterworth_attenuate_dB(omega_c)), stroke: dash-style)

        content((omega_c, 7.8), [$omega_c approx 6.29 times 10^3 "rad/s"$])
        content((150, -7), [$-3 "dB"$], anchor: "west")
      })
    })
  })
]

Butterworth 滤波器的衰减满足
$
alpha(omega) = -20 lg abs(H(j omega)) = 10 lg[1 + (omega / omega_c)^(2N)]
$

- 当 $omega = 0$，$alpha = 0 "dB"$；

- 当 $omega = omega_c$，$alpha = 10 lg 2 = 3 "dB"$，所以 $omega_c$ 是滤波器的截止频率；

- 当 $omega >> omega_c$， $alpha approx 20 N lg (omega / omega_c)$，滤波器阶数越高，频率增大时的阻带衰减越明显。

===== 设计 Butterworth 模拟滤波器

====== 系统中的零点和极点

设计 Butterworth 滤波器实际上是设计一个具有合理性质的模拟系统 $H(s)$，在此处对系统的 S 域表现与其性质的关联进行复习。

前文的叙述表明复指数信号是 $e^(s_0 t)$ 是这类系统的基本单位，令输入信号为 $x(t) = e^(s_0 t)$ 时，考虑因果系统传输函数为
$
H(s) = integral_(0)^(+oo) h(tau) e^(-s tau) d tau
$

同时带入 $y(t) = x(t) convolve h(t)$
$
y(t) = integral_(0)^(+oo) h(tau) x(t - tau) d tau = e^(s_0 t) integral_(0)^(+oo) h(tau) e^(-s_0 tau) d tau = H(s_0) e^(s_0 t)
$
其中 $e^(s_0 t)$ 称作该点的匹配信号。需要注意，仅当 $s_0$ 位于收敛域内，该表达式才有效，即 $s_0$ 的实部大于系统各个极点的实部的最大值。否则积分发散。

也就意味着，在 ROC 内，输出复指数信号的强度和 $H(s_0)$ 正相关，而拆解其表达式有
$
H(s) = (sum_(i=0)^(m) b_i s^i) / (sum_(k=0)^(n) a_k s^k) = K (product_i (s - z_i)) / (product_k (s - p_k))
$

可以发现，决定输出信号的强度因子和复频点到所有零点的距离积与到所有极点的距离积之比有关，若复频点离极点“们”越近，响应强度越显著；离零点“们”越近，相应强度越弱。

通过改变零点和极点在复平面上的分布，可以改变虚轴，即 $s = j omega$ 上各个频点的频率特性，进而改变系统的频率响应能力。

可以预见的是，对于左半平面的极点，其越靠近虚轴，其虚部对应频率的响应就越显著，选频特性就越好，幅频响应就越陡峭，同时误差容限就越低，响应也就越病态；越远离虚轴则反之；对于零点而言，其越靠近虚轴，其虚部对应频率的衰减就越显著。

====== 极点对系统收敛性的影响

特征函数的表达式是
$
H(s) = integral_0^(+oo) h(tau) e^(-s_0 tau) d tau
$
使得特征函数有意义的输入不应当令该积分发散。所以，当系统中实部最大的极点实部为 alpha 时，系统的收敛域为#footnote[这是对于因果信号而言。]
$
Re(s) > alpha
$

在 S 域上，越向正向移动，表明 $e^(-s t)$ 向系统中越引入外部衰减；越向负向移动，表明越引入外部发散。

所以，当系统收到 ROC 内的匹配复指数信号，那么该信号的发散态势不足以抵过系统的衰减态势，系统最终得以收敛。而 ROC 外则是反之。

除去讨论 ROC 上的输入，极点本身是系统函数分母为 0 的产物，如果系统收到输入 $x(t) = e^(p_0 t)$，其中 $p_0$ 是 S 平面上的极点，那么系统的输出会发散吗？答案是所有左半平面的极点都不会导致发散，所有右半平面的都会，而虚轴上的极点则视情况而定。以下是几个例子

取一阶系统作为对象，它的微分方程、初始状态和传递函数为
$
  frac(d y(t), d t) = p y(t) + x(t), quad y(0) = y_0, quad H(s) = frac(1, s - p)
$
其中 $p$ 是系统唯一的极点。高阶系统可以分解为这样的一阶环节和共轭极点对构成的二阶环节之和，所以它的行为具有代表性，使用它来进行举例。方程两侧同乘 $e^(-p t)$，左侧化为 $e^(-p t) y(t)$ 的导数，从 $0$ 到 $t$ 积分得到完全解
$
  y(t) = underbrace(y_0 e^(p t), "零输入响应") + underbrace(integral_0^t e^(p (t - tau)) x(tau) d tau, "零状态响应")
$
第一项由初始状态决定，第二项由输入决定。

零输入时 $x(t) = 0$，只有第一项。记 $p = sigma + j omega_d$，由 $abs(e^(j omega_d t)) = 1$ 可知 $abs(y(t)) = abs(y_0) e^(sigma t)$，响应的包络只由极点的实部决定，虚部只决定振荡的快慢。

匹配输入取 $x(t) = e^(p t) u(t)$，其中 $u(t)$ 是单位阶跃函数，表示输入在 $t = 0$ 时接入；同时令 $y_0 = 0$，只观察零状态响应，有
$
  integral_0^t e^(p (t - tau)) e^(p tau) d tau = e^(p t) integral_0^t d tau = t e^(p t)
$
其包络为 $t e^(sigma t)$。系统的零输入响应/零状态响应随极点位置的变化汇总于下表。

#table(
  columns: (auto, auto, auto),
  align: center + horizon,
  inset: 7pt,
  stroke: 0.5pt + gray,
  table.header([极点位置], [零输入响应], [匹配输入下的零状态响应]),
  [$sigma < 0$], [$abs(y_0) e^(sigma t)$，衰减到零], [$t e^(sigma t)$，最大值 $frac(1, e abs(sigma))$，有界],
  [$p = j omega_0$], [$y_0 e^(j omega_0 t)$，等幅振荡], [$t e^(j omega_0 t)$，幅度线性增长，无界],
  [$p = 0$], [$y_0$，保持不变], [$t$，线性增长，无界],
  [$sigma > 0$], [$abs(y_0) e^(sigma t)$，指数增长，无界], [$t e^(sigma t)$，指数增长，无界],
)

下面给出实际系统的工作状态表明上面的例子。

#example("左半平面：电阻电容放电回路")[
  充电后的电容经电阻放电，两端电压满足
  $
    R C frac(d u_C, d t) + u_C = x(t), quad p = -frac(1, R C)
  $
  零输入响应为 $u_C (t) = U_0 e^(-t / (R C))$，初始电压 $U_0$ 逐渐衰减到零。

  贡献匹配输入时 $x(t) = e^(-t / (R C)) u(t)$，系统输出累加出因子 $t$
  $
  y(t) = t e^(-t/(R C)) u(t)
  $

  $t$ 的线性增长慢于 $e^(sigma t)$ 的指数衰减，零状态响应在 $t = R C$ 处达到最大值，随后回落到零。

  故，对于极点位于左半平面的系统，匹配输入与自然状态都维持稳定。
]

#example("虚轴上非原点：电感电容振荡回路")[
  忽略损耗的电感电容振荡回路可以用方程描述为
  $
    frac(d^2 y, d t^2) + omega_0^2 y = x(t), quad H(s) = frac(1, s^2 + omega_0^2)
  $
  极点为 $plus.minus j omega_0$。零输入时设初始状态为 $y(0) = y_0$、$y'(0) = v_0$，有
  $
    y(t) = y_0 cos(omega_0 t) + frac(v_0, omega_0) sin(omega_0 t)
  $
  两项叠加后的幅度恒定，回路以固有频率 $omega_0$ 等幅振荡，电感中的磁场能量与电容中的电场能量周期性地相互转化，没有损耗。

  匹配输入是同一频率的余弦 $x(t) = cos(omega_0 t) u(t)$，幅度恒为 $1$，属于有界输入。取拉普拉斯变换
  $
    Y(s) = frac(1, s^2 + omega_0^2) dot frac(s, s^2 + omega_0^2) = frac(s, (s^2 + omega_0^2)^2)
  $
  而 $t sin(omega_0 t)$ 的拉普拉斯变换是 $2 omega_0 s / (s^2 + omega_0^2)^2$，所以零状态响应为
  $
    y(t) = frac(t, 2 omega_0) sin(omega_0 t)
  $
  输入每经过一个周期都恰好与系统的振荡同步，能量不断累积，幅度随时间线性增长，输入有界而输出无界。

  所以，虚轴有零点的系统表现为其可以自行在对应频率上维持震荡，同时在匹配输入下发散，对应的频率由于具备自持性，称作*自然频率*。
]

#example("原点是极点：积分器")[
  极点在原点时 $p = 0$，系统成为积分器 $frac(d y, d t) = x(t)$，$H(s) = 1 / s$。以水箱为例，液位是净流入量对时间的积分。零输入时没有净流入，$y(t) = y_0$，液位保持在初始高度，系统维持原位。

  匹配输入是 $e^(0 dot t) = 1$，即直流。以单位流量恒定注入时，零状态响应为
  $
    y(t) = integral_0^t d tau = t
  $
  液位线性上升，输入有界而输出无界。

  所以，系统在直流状态下自持，等效为自然频率为 $0$。匹配输入下发散。
]

#example("右半平面：复利")[
  余额按固定比例 $r$ 连续增长的存款满足
  $
    frac(d y, d t) = r y, quad p = r > 0
  $
  即使没有任何存取，余额也从本金 $P$ 增长为 $P e^(r t)$，零输入响应自行发散。它的匹配输入 $x(t) = e^(r t) u(t)$ 本身就是无界的，更是致使系统发散。

  系统除非输入一定程度的衰减信号，否则系统必然自行发散。
]

对于有极点的系统：

- 左半平面的极点在零输入和匹配输入下都有界；

- 右半平面的极点零输入即发散；

- 虚轴上的单重极点介于两者之间，零输入时维持住自身的振荡或直流，只在匹配的有界输入下线性发散。若虚轴上的极点是重极点，零输入响应本身就会发散，例如 $H(s) = 1 / s^2$ 的零输入响应为 $y_0 + v_0 t$。

所以，总而言之，当系统将极点都部署在左半平面，那么虚轴也将纳入 ROC，系统对一般周期信号具备稳定性，同时也具备一定的抗发散能力，从而具备健壮性。当然，为了获取更好的选频能力，极点也不能离虚轴向左太远，这就需要设计师均衡设计极点。

要制作振荡器，可以有意安排虚轴上具备极点，令其自持。同时要避免共振输入致使系统输出病态。

对于稳定工作的系统，不应当设置极点到右半平面。但是一些系统可能需要这种发散特性，如振荡器的起振，所以在需要时也可以利用其不稳定特性。

====== Butterworth 滤波器的极点状态

分析 Butterworth 滤波器的极点分布，有
$
abs(H(s))^2 = H(s) dot H(-s) = 1 / (1 + (-s^2 / omega^2)^N)
$

所有满足方程
$
(s)^(2N) = (-1)^(N+1) (omega_c)^(2N)
$
的解 $p_i$ 都是系统的极点，推演得到极点都位于半径为 $omega_c$ 的圆上，表现为

// 极点
#let poles(n) = range(0, 2 * n).map(k => {
  let th = (2 * k + n + 1) * calc.pi / (2 * n)
  (calc.cos(th), calc.sin(th))
})

#let tick-label(v) = if calc.abs(calc.abs(v) - 1) < 1e-6 { [] } else { str(v) }

#let pole-figure(n) = figure(
  cetz.canvas({
    import cetz.draw: *
    set-style(
      axes: (stroke: .5pt, tick: (stroke: .5pt), grid: (stroke: 0.3pt + gray.lighten(50%))),
      legend: (stroke: none, orientation: ttb, item: (spacing: .3), scale: 80%),
    )
    cetz-plot.plot.plot(
      axis-style: "school-book",
      size: (5, 5),
      x-min: -1.4, x-max: 1.4, y-min: -1.4, y-max: 1.4,
      x-tick-step: 0.5, y-tick-step: 0.5, x-grid: true, y-grid: true,
      x-format: tick-label, y-format: tick-label,
      x-label: $upright("Re")$, y-label: $upright("Im")$,
      legend: (0, -1.68),
      legend-anchor: "north",
      {
        // 单位圆：参数曲线
        cetz-plot.plot.add(t => (calc.cos(t), calc.sin(t)), domain: (0, calc.tau), samples: 120, label: [$|s| = omega_c$], style: (stroke: 1pt + blue))
        // 左/右半平面的根
        cetz-plot.plot.add(poles(n).filter(p => p.first() < 0), style: (stroke: none), mark: "x", mark-size: 0.14, mark-style: (stroke: 1.2pt + red), label: [$H(s)$])
        cetz-plot.plot.add(poles(n).filter(p => p.first() > 0), style: (stroke: none), mark: "x", mark-size: 0.14, mark-style: (stroke: 1.2pt + gray.darken(30%)), label: [$H(-s)$])
      },
    )
  }),
  caption: [$N = #n$ 时 $s^(2N) = (-1)^(N+1) (omega_c)^N$ 的根],
)

#grid(
  columns: (1fr, 1fr),
  gutter: 8mm,
  pole-figure(5),
  pole-figure(4),
)

$
s_k = cases(
  exp(j pi/N k) quad N "为奇数",
  exp(j pi/N k + pi/(2N)) quad N "为偶数"
)
$

将 $abs(H(s))^2$ 归一化处理，结果如下
$
abs(H(s))^2 = (omega_c)^N / (product_i (s - p_i))
$
其中 $p_i$ 是 $|s| = omega_c$ 圆上的极点。

由于右半平面的极点会导致系统发散，所以只选取左半平面的构造滤波器，可以发现当 $N$ 固定时，这些极点的模与 $omega_c$ 有关，而幅角不变，所以写出当 $abs(s) = 1$ 单位圆时，不同 $N$ 所对应的分母多项式

#align(center)[
  #block(
    inset: 8pt,
    radius: 6pt,
    table(
      columns: (1fr, 1fr),
      stroke: none,
      table.hline(),
      align: center,
      table.header(
        [#text(weight: "bold")[$N$]],
        [#text(weight: "bold")[B_N (s)]],
      ),
      table.hline(stroke: 0.5pt),
      [1], [$s + 1$],
      [2], [$s^2 + sqrt(2) s + 1$],
      [3], [$(s + 1)(s^2 + s + 1)$],
      [4], [$(1 + 0.765s + s^2)(1 + 1.848s + s^2)$],
      table.hline(),
    )
  )
]

然后，表达式完全可以化为
$
abs(H(s))^2 = 1 / (B_N (s / omega_c))
$

这便是 Butterworth 模拟滤波器的设计。

最后要谈及的一点是该系统的群时延，显然该系统不是完全线性的
$
tau = frac(d[arg[H (j omega)]], d omega)
$
该系统的相频响应在不同频率处不同，实际上，该系统在 $omega = 0$ 附近相频响应基本平坦，而在 $omega_c$ 附近出现峰。

===== 使用冲激响应不变法转换滤波器为数字滤波器

模拟 Butterworth 滤波器形式为
$
H_a (s) = 1 / (B_N (s))
$

这意味着可以根据极点转换其为部分分式，$N$ 阶滤波器具有 $N$ 个左半平面极点
$
H_a (s) = sum_(k = 1)^(N) frac(A_k, s - s_k)
$

查表 S 逆变换可以得知对应的冲激响应为
$
h(t) = sum_(k = 1)^(N) A_k e^(s_k t) u(t)
$

对冲激响应作逆变换，以 $T$ 作为周期采样有
$
h(n) = sum_(k = 1)^(N) A_k e^(s_k n T) u(n T)
$

然后按照 Z 变换表将其变换为系统函数
$
H(z) = frac(A_k, 1 - e^(s_k T) z^(-1))
$

这便是该系统的系统函数，其是对模拟冲激响应的 $T$ 间隔采样。对于每一个极点 $s_k$，它们都被映射到 Z 面上对应 $z_k = e^(s_k T)$ 的位置。

值得注意的是，依据前文离散时间傅里叶变换的内容，对于采样信号，其 S 谱在虚轴方向每隔 $(2pi) / T$ 长度重复一次，这使得滤波器在 $omega = pi$ 附近的响应实际上收到一定程度的混叠影响。

===== 使用双线性变换法滤波器为数字滤波器

冲激响应不变法的弊端在于 S 谱本身就存在频谱重复，在搬移时存在混叠问题，位于 $omega = pi$ 附近的频率成分受到另外一个周期的频域响应叠加。

双线性映射法将频率作非线性压缩，然后通过 S 面到 Z 面映射直接构造系统函数

首先，构造频率压缩函数
$
Omega_c = 2/T tan(1/2 Omega T)
$

在 $Omega$ 较小时，两者近似成线性关系，当 $abs(Omega)$ 接近 $pi / T$ 时，$Omega_c$ 急剧增大直到无穷，非线性映射将 $[-pi/T, pi/T]$ 范围内的频率分量映射到 $Z$ 域全域。

此时，若令 $s = j Omega_c$，而 $z = e^(j Omega)$，那么该表达式可以将频率范围无穷的 S 域映射到 Z 域，使得 Z 域的频率圆一整圈即可对应整个频谱

表达式化为
$
j Omega_c = j 2/T sin(1/2 Omega T) / cos(1/2 Omega T)
$

$
s = 2/T (1 - exp(-j Omega T)) / (1 + exp(-j Omega T)) = 2/T (1 - z^(-1)) / (1 + z^(-1))
$

所以，模拟滤波器 $H_a (s)$ 可以经表达式
$
s = 2/T (z - 1) / (z + 1)
$
化为数字滤波器 $H(z)$，保持低频频谱的一致性，同时有效抑制高频的频谱重叠。

这种方法简单直接，但是尤其需要注意原模拟滤波器的频率和数字滤波器的频率不再是线性对应的，使用时仍然需要注意频率换算。

==== 设计 FIR 数字滤波器

FIR 滤波器的主要设计方法是窗函数法，考虑一数字信号序列
$
h_d [n] = omega_c / pi "Sa"[omega_c (n - a)]
$

该序列若是以 $T$ 为周期从模拟系统中抽样得来，那么表达式化作
$
h_d [n] = omega_c / pi "Sa"[omega_c / T (t - a T)]
$

该模拟表达式作傅里叶变换，可以得到模拟频谱是
$
H_d (j omega) = e^(-j omega a T) g_(2omega_c / T) (omega)
$

所以，序列 $h_d [n]$ 是在 $T$ 的采样周期下，对模拟截止频率为 $omega_c$ 的滤波器采样得到的。理论上，将 $h_d [n]$ 与到来信号卷积即可实现理想滤波。

但是，$h_d [n]$ 不可实现，因为其是非因果信号，且 $"Sa"$ 序列无限长。所以不得不作一些取舍：通过将其与一个窗函数相乘，得到削弱版的滤波器。
$
h[n] = h_d [n] dot w[n]
$
合理选择窗函数以达到需求指标的设计过程就被称作窗函数设计法。

窗函数 $w[n]$ 的频谱 $W(e^(j omega))$ 在 $omega = 0$ 处有一个最高的峰，称作主瓣，其宽度定义为两侧第一零点之间的距离。

主瓣之外两侧依次衰减的一系列小峰称作旁瓣，旁瓣峰值是最大旁瓣（一般是第一旁瓣）相对主瓣峰值的分贝数，旁瓣下降速率描述旁瓣峰值随频率增高而衰减的快慢。

时域相乘对应频域卷积，所以加窗后滤波器的频谱是理想响应 $H_d (e^(j omega))$ 与窗频谱 $W(e^(j omega))$ 的卷积。通带与阻带之间响应由接近 $1$ 下降到接近 $0$ 的频带称作过渡带，其宽度近似正比于窗的主瓣宽度；

常见的窗包含矩形窗，Bartlett 窗，Hanning 窗，Hamming 窗，Blackman 窗；还有一种可调参数的窗：Kaiser 窗。它们的表达式和对应参数如下表所示，其中 $0 <= n <= N - 1$，$I_0$ 是第一类零阶修正贝塞尔函数，$beta$ 是 Kaiser 窗的形状参数。

#align(center)[
  #block(
    inset: 4pt,
    radius: 3pt,
    text(size: 9pt, table(
      columns: (auto, 1fr, auto, auto, auto, auto, auto, auto),
      inset: 4pt,
      table.hline(),
      align: center,
      table.header(
        [#text(weight: "bold")[窗函数]],
        [#text(weight: "bold")[表达式 $w[n]$]],
        [#text(weight: "bold")[主瓣宽度]],
        [#text(weight: "bold")[旁瓣峰值]],
        [#text(weight: "bold")[下降速率]],
        [#text(weight: "bold")[峰值误差]],
        [#text(weight: "bold")[过渡带]],
        [#text(weight: "bold")[所需长度]],
      ),
      table.hline(stroke: 0.5pt),
      [矩形], [$1$], [$4.0$], [$-13.3$], [$-6$], [$-20.7$], [$0.037 pi$], [$19$],
      [Bartlett], [$1 - abs(2 n \/ (N - 1) - 1)$], [$8.2$], [$-26.4$], [$-9$], [无波纹], [--], [--],
      [Hanning], [$0.5 - 0.5 cos(2 pi n \/ (N - 1))$], [$8.2$], [$-31.5$], [$-18$], [$-43.9$], [$0.125 pi$], [$65$],
      [Hamming], [$0.54 - 0.46 cos(2 pi n \/ (N - 1))$], [$8.4$], [$-42.3$], [$-6$], [$-53.7$], [$0.133 pi$], [$69$],
      [Blackman], [$0.42 - 0.5 cos(2 pi n \/ (N - 1)) + 0.08 cos(4 pi n \/ (N - 1))$], [$12.2$], [$-58.1$], [$-18$], [$-75.1$], [$0.224 pi$], [$113$],
      [Kaiser \ $beta = 3.40$],
      table.cell(rowspan: 3)[$frac(I_0(beta sqrt(1 - (2 n \/ (N - 1) - 1)^2)), I_0(beta))$],
      [$6.0$], [$-26.8$], [$-6$], [$-40.2$], [$0.090 pi$], [$47$],
      [Kaiser \ $beta = 5.65$], [$8.4$], [$-41.7$], [$-7$], [$-59.6$], [$0.145 pi$], [$75$],
      [Kaiser \ $beta = 8.96$], [$12.3$], [$-65.6$], [$-12$], [$-89.5$], [$0.228 pi$], [$117$],
      table.hline(),
    )),
  )
]

表中数据由数值计算得到：主瓣宽度以 $pi \/ N$ 为单位，旁瓣峰值和峰值误差 $20 lg delta$ 以 dB 为单位，下降速率以 dB/倍频程为单位；过渡带是窗长 $N = 51$、理想低通滤波器截止频率为 $0.4 pi$ 时的宽度，所需长度是过渡带不超过 $0.1 pi$ 的最小奇数长度。

可以看出，峰值误差只取决于窗的类型，几乎不随 $N$ 变化；旁瓣峰值越低的窗，主瓣越宽，同样长度下过渡带也越宽。下降速率与主瓣宽度没有这种关系，Hanning 窗和 Hamming 窗的主瓣宽度相近，前者下降快但旁瓣峰值高，后者旁瓣峰值低但下降慢。

上文所提及的窗函数是对称的，通过适当设计参数，得到的 $h[n]$ 滤波器冲激响应也可以是对称的，这恰好引出 FIR 的一大优势，即线性相位特性。

具体来说，FIR 滤波器可以具备线性相位特性，线性相位特性指的是系统的相频响应满足
$
theta(omega) = -tau omega "或" theta(omega) = theta_0 - tau omega
$
前者称作第一类线性相位条件，后者称作第二类线性相位条件，第一类条件使得信号通过系统后可以不存在相位失真。第二类条件会改变输出波形，不过不会造成频率信息的损失。

一些证明表明，当系统的冲激响应偶对称/奇对称时，对应的相频响应满足第一类/第二类相位条件。

这是因为，对于偶对称，可以将 $H(z)$ 代换为
$
H(z) = h(N - n - 1) z^(-n) = z^(-(N - 1)) H(z^(-1))
$

所以，表达式 $H(z)$ 代换为
$
H(z) = 1/2 [H(z) + H(z)] = 1/2 [H(z) + z^(-(N - 1)) H(z^(-1))]
$

进一步的简化将表明
$
H(z) = z^(-(N-1)/2) sum_(n=0)^(N-1) h[n] [1/2 (z^(-n + (N-1)/2) + z^(n - (N-1)/2))]
$

如果代入 $z = e^(j omega)$，那么可以得到幅频和相频响应
$
H_g (omega) = sum_(n=0)^(N-1) h[n] cos[(n - (N - 1)/2) omega] \
theta(omega) = -1/2 (N-1) omega
$

这表明该滤波器拥有线性相位特性。

对于奇对称，也有
$
H_g (omega) = sum_(n=0)^(N-1) h[n] sin[(n - (N - 1)/2) omega] \
theta(omega) = -1/2 (N-1) omega - pi/2
$
其中第二类相位条件的 $theta_0 = -pi/2$

值得注意的是，$N$ 为偶数或奇数，序列对称形式是奇对称还是偶对称。会影响系统的幅频响应 $H_g (omega)$，以至于影响其是否适用于高通/低通滤波器的设计。

可以通过拆解 $H_g (omega)$ 表达式中的求和项为前半部分和后半部分来拼凑表达式，有

- 偶对称，$N$ 为偶数
$
H_g (omega) = sum_(n=0)^(N/2 -1) 2h(n) cos[(n - (N-1)/2) omega]
$
当 $omega = pi$ 时，余弦部分恒等于 0，其不适合设计高通滤波器

- 偶对称，$N$ 为奇数
$
H_g (omega) = sum_(n=0)^((N-3)/2) 2h(n) cos[(n - (N-1)/2) omega] + h((N-1)/2)
$
当 $omega = 0 "或" pi$，它们不等于常数，故其无限制

- 奇对称，$N$ 为偶数
$
H_g (omega) = sum_(n=0)^(N/2 -1) 2h(n) sin[(n - (N-1)/2) omega]
$
当 $omega = 0$，正弦部分等于 0，其不适合低通滤波器。

- 奇对称，$N$ 为奇数
$
H_g (omega) = sum_(n=0)^((N-3)/2) 2h(n) sin[(n - (N-1)/2) omega]
$
不适合低通或高通。

==== FIR 和 IIR 滤波器的特点总结

IIR 滤波器可以使用更低的阶数做到更好的效果，阶数低对应延迟也越低，运算量也越低。其缺点在于有极点，需要可靠设计避免发散，其非线性相位也会带来相位失真。

FIR 滤波器可以做到严格线性相位，可以尽可能保证波型保真，且系统必定稳定。但是其缺点在于需要高阶数作为效果保障，其处理延迟也更大。

