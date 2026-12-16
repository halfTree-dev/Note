#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style

== 传输线

=== 传输线波导模型

传输线指的是一对导线，其两端各具有一对接口，用于连接信号源或负载。

理想的导线中，电压和电流处处相等，但是实际的导线并非如此，其具备分布参数，传输线上处处有寄生电感，处处有寄生电容#footnote[寄生电感和寄生电容是可以通过麦克斯韦方程组求解得到的，对于常见的双绞线模型而言，线之间可以存储电磁场能量，等效有寄生电容电感。]，还可能有线阻和漏电跨导，传输线可以等效为如下的电路

#figure(image("images/传输线-1.png", width: 75%),
  caption: [
    传输线等效模型
  ]
)

对于直流或低频的信号而言，电感近似短路，电容近似开路，此时传输线的寄生参数对信号几乎没有影响，传输线仍然遵循电压电流处处相等的规律。称工作在此种条件下的电路为集总参数电路，该电路中的元件长度 $d$ 远小于信号的波长 $lambda$，即
$
d << lambda = c / f
$

当信号频率较高时，寄生参数对于电压的影响不可忽略，此时传输线不再遵循电压电流处处相等的规律，为进一步分析传输线上的信号，接下来将传输线分为多个下图所示的“线元”

#figure(image("images/传输线-2.png", width: 65%),
  caption: [
    传输线的线元
  ]
)

设单位长度的线阻、漏电跨导、寄生电感、寄生电容为 $R, G, L, C$，这段线元的长度为 $Delta z$，依靠 KVL 和 KCL，可以列得方程
$
cases(
  v(z) - (R + j omega L) i(z) Delta z = v(z + Delta z),
  i(z) - (G + j omega C) v(z + Delta z) Delta z = i(z + Delta z)
)
$

令 $frac(v(z + Delta z) - v(z), Delta z) = frac(d v(z), d z)$，$frac(i(z + Delta z) - i(z), Delta z) = frac(d i(z), d z)$，移项并整理方程，可以得到以下微分方程

$
cases(
  frac(d v(z), d z) = - (R + j omega L) i(z),
  frac(d i(z), d z) = - (G + j omega C) v(z)
)
$

对上述方程继续对 $z$ 求导，可以得到以下亥姆霍次方程组
$
cases(
  frac(d^2 v(z), d z^2) = - (R + j omega L)(G + j omega C) v(z),
  frac(d^2 i(z), d z^2) = - (R + j omega L)(G + j omega C) i(z)
)
$

对于该方程而言，其具有以下通解
$
v(z) = V^+ e^(- gamma z) + V^- e^(gamma z) \
i(z) = 1/(Z_0) [V^+ e^(- gamma z) - V^- e^(gamma z)]
$

其中 $gamma$ 为传输线的传播常数，$Z_0$ 为传输线的特征阻抗，其表达式为
$
gamma = sqrt((R + j omega L)(G + j omega C)) \
Z_0 = sqrt((R + j omega L)/(G + j omega C)) \
gamma = j omega sqrt(L C) "（介质没有线损时）" \
Z_0 = sqrt(L / C) quad "（介质没有线损时）"
$

所以，在传输线上的信号传递具有波的性质，且传输线上的波可以正向传播 $e^(- gamma z)$ 或负向传播 $e^(gamma z)$。其中连接传输线的信号源是波的发起者，负载是波的接收者。

在无损传输线上传输时，波的速率可以通过以下方程组推导
$ v(z) - v(z + dif z) = L dif z frac(partial i, partial t)
  arrow.r frac(partial v, partial z) = -L frac(partial i, partial t) $
$ i(z) - i(z + dif z) = C dif z frac(partial v, partial t)
  arrow.r frac(partial i, partial z) = -C frac(partial v, partial t) $

联立可得
$
frac(partial^2 v, partial z^2) = L C frac(partial^2 v, partial t^2)
$

可以推得在无损传输线上传输的波，其波速为
$
v_p = 1 / sqrt(L C)
$

给定传输信号的角频率 $omega$ 时，可以计算出传输波的波长
$
lambda = 2 pi v_p / omega = (2 pi) / (omega sqrt(L C)) = (2 pi) / (beta)
$
其中 $gamma = alpha + j beta$。

=== 传输线的信号传导效果与阻抗匹配

要求解信号在传输线上传播的模式，实际上是求解该通解在以下两个约束条件：负载处满足 $v(z) / i(z) = Z_L$ 和信号源处满足 $v(z) = V_s$ 的特解。

假定长为 $l$ 的传输线接入负载 $Z_L$ 位于 $z = 0$，信号源 $V_s$ 位于 $z = -l$，则可以得到以下方程组

$
cases(
  V^+ e^(gamma l) + V^- e^(- gamma l) = V_s,
  Z_0 frac(V^+ + V^-, V^+ - V^-) = Z_L
)
$

第二个方程整理后表明
$
V^- = Gamma_L V^+
$

其中 $Gamma_L$ 为负向传播波和正向传播波的比值，称为负载反射系数，其表达式为
$
Gamma_L = frac(Z_L - Z_0, Z_L + Z_0)
$

代入该比值到第一个方程有最终表达式
$
cases(
  V^+ = frac(V_s e^(-gamma l), 1 + Gamma_L e^(-2 gamma l)),
  V^- = frac(V_s Gamma_L e^(-gamma l), 1 + Gamma_L e^(-2 gamma l)),
)
$

负载位置的电压 $V_L = V^+ + V^-$ 为
$
  V_L = frac(V_s (1 + Gamma_L) e^(-gamma l), 1 + Gamma_L e^(-2 gamma l))
$

可以发现，若 $Gamma_L != 0$，则 $V_L != V_s e^(-gamma l)$，也就意味着当反射系数不为 0 时，负载处的电压波形会产生失真，这种现象被称作“反射”。

要想不发生反射，反射系数必应为 0，对应 $Z_L = Z_0$，即负载阻抗与传输线特性阻抗相等。此时 $V_L = V_s e^(-gamma l)$，即传输线的信号传导效果最佳（仅有相位移动），这称作“阻抗匹配”。

#line(length: 100%)

当信号源并非理想信号源，而是具备 $Z_s$ 的内阻时，输入端边界条件变为分压关系 $v(z) = V_s - Z_s i(z)$

经过类似的计算，可以解得
$ cases(
  V^+ = frac(Z_0 V_s, Z_S + Z_0) dot frac(e^(-gamma l), 1 - Gamma_S Gamma_L e^(-2 gamma l)),
  V^- = frac(Z_0 V_s, Z_S + Z_0) dot frac(Gamma_L e^(-gamma l), 1 - Gamma_S Gamma_L e^(-2 gamma l)),
) $

其中信号源反射系数 $Gamma_S = frac(Z_S - Z_0, Z_S + Z_0)$，结合 $V^- = Gamma_L V^+$。

负载处的电压 $V_L = V^+ + V^-$ 为
$
  V_L = frac(Z_0 V_s (1 + Gamma_L), Z_S + Z_0) dot frac(e^(-gamma l), 1 - Gamma_S Gamma_L e^(-2 gamma l))
$

可以发现，只要源与负载任一端与 $Z_0$ 匹配（$Gamma_S = 0$ 或 $Gamma_L = 0$），多次反射项 $Gamma_S Gamma_L e^(-2 gamma l)$ 即消失，传递到负载端的信号不会发生除幅度改变、信号延迟以外的其它失真。在真实的信号传递业务中，进行阻抗匹配的策略有“单端匹配”（仅源/负载端与 $Z_0$ 匹配），“双端匹配”（两端都与 $Z_0$ 匹配）。

=== 从传输线看进去的阻抗

假设传输线的长度为 $l$，接入终端电阻为 $Z_L$，那么从传输线的输入端看进去的阻抗 $Z_"in"$ 可以通过公式计算得出

看进去的等效负载由电压和电流之比得出
$
Z_i = frac(v(-l), i(-l)) \
v(-l) = V^+ e^(gamma l) + V^- e^(-gamma l) \
i(-l) = frac(V^+ e^(gamma l) - V^- e^(-gamma l), Z_0)
$

代入 $Gamma_L = frac(V^-, V^+) = frac(Z_L - Z_0, Z_L + Z_0)$，所以有

$
Z_i (-l) = Z_0 frac(e^(2 gamma l) + Gamma_L, e^(2 gamma l) - Gamma_L) = Z_0 frac(Z_L (e^(2 gamma l) + 1) + Z_0 (e^(2 gamma l) - 1), Z_L (e^(2 gamma l) - 1) + Z_0 (e^(2 gamma l) - 1))
$

整理为双曲正切函数形式

$
Z_i (-l) = Z_0 frac(Z_L + Z_0 tanh(gamma l), Z_0 + Z_L tanh(gamma l))
$

当传输线是无损的，即 $gamma = j beta = j omega sqrt(L C)$ 仅包含虚部，上式简化为
$
Z_i (-l) = Z_0 frac(Z_L + j Z_0 tan(beta l), Z_0 + j Z_L tan(beta l))
$

当阻抗严格匹配，看入的阻抗 $Z_i = Z_0 = Z_L$，如若不匹配，则阻抗 $Z_i$ 视终端电阻和特征阻抗以及传输线长度而定。

当传输线有损且无限长，那么 $tanh(gamma l) -> 1$，所以看入的阻抗 $Z_i -> Z_0$，此时看入的等效阻抗与终端阻抗无关。

当传输线的末端开路或短路，$Z_L = 0$ 或 $Z_L -> oo$，看入的阻抗为纯电抗 $Z_i = j Z_0 tanh(gamma l)$ 或 $Z_i = -j Z_0 coth(gamma l)$。

当传输线的长度为 $lambda / 2$ 或 $lambda / 2 + k lambda / 2$，则 $tan(beta l) = 0$，从传输线输入处的输入阻抗 $Z_i(-l) = Z_L$。相当于从信号源直接看到终端负载，这被称作半波长阻抗变换器。

当传输线的长度为 $lambda / 4$ 或 $lambda / 4 + k lambda / 2$，则 $tan(beta l) -> oo$，从传输线输入处的输入阻抗 $Z_i(-l) = Z_0^2 / Z_L$，当需要阻抗匹配时，指定负载和等效输入阻抗的几何平均值等于特征阻抗即可，这被称作1/4波长阻抗变换器。合适的阻抗变换器可以匹配前节消除反射。

=== 行波、驻波状态与反射系数变换

上方的推导表明传输线中的传导波由两部分方向相反的行波合成而得
$
v(z) = V^+ e^(-gamma z) + V^- e^(gamma z)
$

在终端 $z = 0$ 可以导出
$
Gamma(0) = (V^- e^(0)) / (V^+ e^(0)) = V^- / V^+ = (Z_L - Z_0) / (Z_L + Z_0)
$

从终端向信号源处推，发现可以定义传输线上各点的等效反射系数，为该点处反射电压和入射电压的比值
$
Gamma(-l) = (V^- e^(-gamma l)) / (V^+ e^(gamma l)) = Gamma(0) e^(- 2 gamma l)
$

对于无损线，$gamma = j beta = j omega sqrt(L C)$，此时
$
Gamma(-l) = Gamma(0) e^(- 2j beta l)
$

所以，沿线的反射系数模长不变，沿线推进改变相位。以 $lambda / 2$ 为周期循环。

根据上述理论，传播线上各点的反射系数幅值处处相等（包括负载），所以可以根据反射系数幅值定义以下几种波形在传输线上传播的状态

- 行波状态：$abs(Gamma(l)) = 0$

行波状态下传输线上处处完全没有反射波，各点电压幅值处处相等。

- 驻波状态：$abs(Gamma(l)) = 1$

驻波状态在负载为纯电抗（$abs(Z_L - Z_0) = abs(Z_L + Z_0)$），短路（$Gamma_L = -1$）或开路（$Gamma_L = 1$）时出现，此时在传输线上形成纯驻波，对终端的净功率流为 0。

- 行驻波状态：$abs(Gamma(l)) in (0, 1)$


电压驻波比（VSWR）$rho$ 定义为传输线上电压最大值和电压最小值的比值，由于传输线上的电压解为
$
v(z) = V^+ e^(-gamma z) + V^- e^(gamma z)
$
代入 $(V^- e^(-gamma l)) / (V^+ e^(gamma l)) = Gamma(0) e^(- 2 gamma l)$，总电压可以表示为
$
abs(v(z)) = abs(V^+) abs(1 + abs(Gamma_L) e^(j (phi - 2 beta z)))
$

可以发现，最大电压和最小电压（绝对值）的比值为
$
rho = frac(1 + abs(Gamma), 1 - abs(Gamma))
$

电压驻波比在行波状态时达到 $1$，为最好的传输状态；在纯驻波达到 $oo$，为最差。其取值在 $[1, +oo)$ 之间。

另外，根据上文等效阻抗推断，有
$
Z_i (-l) = Z_0 frac(e^(2 gamma l) + Gamma_L, e^(2 gamma l) - Gamma_L)
$

进一步整理为
$
Z_i (-l) = Z_0 frac(1 + Gamma(-l), 1 - Gamma(-l))
$

发现当 $Gamma(-l)$ 为实数时，阻抗也为实数，一些证明指出，电压波腹点和波节点#footnote[即电压震荡幅度最大位置和最小位置]正好对应 $Gamma(-l) = +abs(Gamma_L)$ 和 $Gamma(-l) = -abs(Gamma_L)$ 的情况，即电压波腹点和波节点处的等效阻抗恰巧为实数，且
$
Z_("antinode") = Z_0 rho \
Z_("wavenode") = Z_0 / rho
$

电压波腹点/波节点恰巧对应电流波节点/波腹点，性质同理。

=== 传输线的功率传导效果

在负载端的复功率可以由以下公式计算
$
S(z) = 1/2 V(z) I(z)^*
$

考虑传输线通解公式
$
v(z) = V^+ e^(- gamma z) + V^- e^(gamma z) \
i(z) = 1/(Z_0) [V^+ e^(- gamma z) - V^- e^(gamma z)]
$

位于 $z = 0$，负载位置的电压电流大小为
$
  V_L = V^+ (1 + Gamma_L), quad I_L = frac(V^+ (1 - Gamma_L), Z_0)
$

因此，负载处的复功率为
$
  S_L = abs(V^+)^2 / (2 Z_0) (1 + Gamma_L) (1 - Gamma_L^*)
$

代入实际信号源与负载在传输线中的解
$ cases(
  V^+ = frac(Z_0 V_s, Z_S + Z_0) dot frac(e^(-gamma l), 1 - Gamma_S Gamma_L e^(-2 gamma l)),
  V^- = frac(Z_0 V_s, Z_S + Z_0) dot frac(Gamma_L e^(-gamma l), 1 - Gamma_S Gamma_L e^(-2 gamma l)),
) $

有 $V^+$ 的表达式
$
abs(V^+)^2 = frac(Z_0^2 |V_s|^2, |Z_S + Z_0|^2) frac(e^(-2 alpha l), |1 - Gamma_S Gamma_L e^(-2 gamma l)|^2)
$

其中 $gamma = sqrt((R + j omega L)(G + j omega C)) = alpha + j beta$，顺带有 $|e^(-gamma l)|^2 = e^(-2 alpha l)$

$ S_L = frac(Z_0 |V_s|^2, 2 |Z_S + Z_0|^2) dot frac(e^(-2 alpha l), |1 - Gamma_S Gamma_L e^(-2 gamma l)|^2) [(1 - |Gamma_L|^2) + 2 j "Im"(Gamma_L)] $

将视在功率拆解为有功和无功两部分
$ P_L = frac(Z_0 |V_s|^2, 2 |Z_S + Z_0|^2) dot frac(e^(-2 alpha l) (1 - |Gamma_L|^2), |1 - Gamma_S Gamma_L e^(-2 gamma l)|^2) $
$ Q_L = frac(Z_0 |V_s|^2, |Z_S + Z_0|^2) dot frac(e^(-2 alpha l) "Im"(Gamma_L), |1 - Gamma_S Gamma_L e^(-2 gamma l)|^2) $

观察可以得到以下规律

1. 阻抗不匹配时，有功功率具有衰减因子 $(1 - |Gamma_L|^2)$，所以阻抗匹配对功率传输有重要作用。
2. 存在线损时（即特征阻抗具有虚部），功率具有衰减因子 $e^(-2 alpha l)$，线损对功率传输具有阻碍作用。
3. 功率源的内阻会阻碍功率传输。
4. 功率因数
$
cos Phi_L = P_L / abs(S_L) = frac(1 - |Gamma_L|^2, sqrt((1 - |Gamma_L|^2)^2 + (2 "Im"(Gamma_L))^2))
$

经过复杂的推导，上式实际上可以简化为
$
cos Phi_L = R_L / abs(Z_L)
$

其中 $R_L$ 表明 $Z_L$ 的实数部分，当终端负载是纯阻性的，功率因数为 1，否则功率因数因电抗而下降。

=== 阻抗圆图

上文所述关于传输线有诸多公式，性质，非常复杂。阻抗圆图是传输线计算的可视化工具，用于在已知某点等效输入阻抗（例如终端负载已知）的情况下，分析传输线上反射系数的变化、驻波比等性质；同时还能够在传输线上模拟信号的传导情况；还能够辅助工程师进行阻抗匹配。#footnote[这种描述方法由菲利普·黑格·史密斯（Philip Hagar Smith）、水桥东作、阿米尔·拉法伊洛维奇·沃尔佩特三人分别独立发明。所以阻抗圆图也称作 Smith 圆图，水桥图，沃尔佩特图。]

可以在以下在线连接体验：#link("https://faymek.github.io/smith-chart/")

下文将先介绍阻抗是如何在图中表示的，其数学原理为何，再介绍图的常见用法。

#figure(image("./images/smith.pdf", width: 120%),
  caption: [
    阻抗圆图
  ]
)


==== 阻抗圆图数学原理

阻抗圆图是一个特殊坐标系，基于对表示某点等效输入阻抗的笛卡尔坐标系进行复变换得到，其映射过程如下所示

首先，对于某个需要分析的某点阻抗 $Z$，将其进行归一化处理，对于特征阻抗为 $Z_0$ 的传输线，计算
$
z = Z / Z_0
$

该阻抗是一个复数，可以将其置放在复平面中，当 $z = 1$，阻抗完全匹配；当 $z = 0$，相当于该点短路；当 $z$ 的实部无穷大，相当于该点开路。

可以证明，复平面上的任何一个点与一个阻抗值一一对应，接下来，对该复平面应用以下数学变换
$
w = (z - 1) / (z + 1)
$

由于反射系数定义为 $Gamma = (Z_L - Z_0) / (Z_L + Z_0)$，所以变换后的平面 $w$ 各点对应的复数值就对应该阻抗 $Z$ 对应的反射系数值。且由于对于任何实部不为负的阻抗 $Z_L$，反射系数 $abs(Gamma) in [0, 1]$，所以整个右复平面都被投影到新平面 $w$ 的一个单位圆内。

接下来分析更具体的投影规则，假设原阻抗平面有某点 $z = r + j x$，投影后该点投影到 $w = u + j v$，代入变换表达式，且根据实部和虚部相等，有
$
r = frac(1 - abs(w)^2, (1 - u)^2 + v^2) \
x = frac(2 v, (1 - u)^2 + v^2)
$

现在，对两个方程分别进行整理，可以得到
$
(u - r / (1 + r))^2 + v^2 = (1 / (1 + r))^2 \
(u - 1)^2 + (v - 1/x)^2 = (1/x)^2
$

仔细观察，发现原来在阻抗复平面上的阻抗点 $z = r + j x$ 在变换后的平面上投影点 $w = u + j v$ 的位置由两个圆的交点决定，它们分别是

- 圆心位于 $(r / (1 + r), 0)$ 经过 $(1, 0)$ 的圆

- 圆心位于 $(1, 1 / x)$ 经过 $(1, 0)$ 的圆

这便是阻抗图中许多圆弧线的由来，它们本质上是坐标轴，用来定位一个阻抗值。

#figure(image("./images/smith圆图坐标系.png", width: 95%),
  caption: [
    由两个圆的交点确定归一化阻抗 $z = 0.60 + 0.61 j$
  ]
)

称所有第一类圆，即圆心位于实轴上的为电阻圆；称所有第二类圆，即圆心位于 $x = 1$ 上的圆为电抗圆。

所以，一系列电阻电抗圆的交点即表明一个阻抗值，又表明对应该点的反射系数。

== 规则波导

=== 矩形规则波导的电磁表达式

波导是一种将电磁波能量从一个地方传到另一个地方的器件，常见的形式有中空的金属管体，腔体内电磁波在腔体边界发生反射，而不是耗散到空间中，这使得电磁波能损失较小地从管道的一端传递到另一端。

规则波导指的是横截面几何形状，尺寸和填充媒质在轴线方向都不改变的均匀直波导。

常见的波导有矩形波导，在矩形波导内部区域，没有自由电荷、没有电流、填充有 $mu, epsilon$ 的理想均匀各向同性介质。将矩形长为 $a$ 的长边置放在 $x$ 方向，短边 $b$ 置放在 $y$ 方向。

#figure(image("images/波导横截面.png", width: 75%),
  caption: [
    波导横截面示意图
  ]
)

在这个区域内，无源的麦克斯韦方程组为
$
cases(
nabla times E = - mu (partial H) / (partial t),
nabla times H = epsilon (partial E) / (partial t)
nabla dot E = 0,
nabla dot H = 0
)
$

对法拉第电磁感应定理取旋度
$
nabla times (nabla times E) = - mu (partial (nabla times H)) / (partial t) = - mu epsilon (partial^2 E) / (partial t^2)
$

旋度的矢量恒等式有
$
nabla times (nabla times E) = nabla (nabla dot E) - laplace E = - laplace E)
$

所以原表达式化为
$
nabla^2 E - mu epsilon (partial^2 E) / (partial t^2) = 0
$

假设 $E(vec(r), t) = "Re"[E(vec(r)) exp(j omega t)]$，那么 $(partial^2 E) / (partial t^2) = - omega^2 E$，所以方程化为
$
nabla^2 E + k^2 E = 0
$
其中 $k = omega sqrt(mu epsilon)$，称为相位常数。

波导壁是理想导体，所以切向电场强度 $hat(t) times E$ 为 $0$，同时法向磁感应强度 $hat(n) dot B$ 为 $0$。

所以，对于矩形波导而言，其边界条件是
$
cases(
  E_y = 0 "," E_z = 0 quad & (x = 0 "或" x = a)
  E_x = 0 "," E_z = 0 quad & (y = 0 "或" y = b)
)
$

对于已知的亥姆霍次方程和边界条件，可以设法采用分离变量法求解。设 $E = psi(x, y) e^(j (omega t - beta z))$，其中 $psi(x, y) = hat(x) psi_x (x, y) + hat(y) psi_y (x, y) + hat(z) psi_z (x, y)$。#footnote[波的群速度表示为波的波包（包络信息）在介质中的传递速度，相速度指的是等相位面的传递速度；在这里，相速度此处设为 $v = omega / beta$，群速度此处为 $v_g = d omega / d beta = beta / (omega mu epsilon)$，群速度是波信息传递的速度。]

那么
$
nabla^2 E = [(nabla^2 psi_x - beta^2 psi_x) hat(x) + (nabla^2 psi_y - beta^2 psi_y) hat(y) + (nabla^2 psi_z - beta^2 psi_z) hat(z)] e^(j (omega t - beta z))
$
其中 $- beta^2 psi_i$ 项来源于对 $e^(j (omega t - beta z))$ 的 $z$ 方向导数。

所以亥姆霍次方程可以分解到

$
nabla^2 psi_x (x, y) + (k^2 - beta^2) psi_x (x, y) = 0 \
nabla^2 psi_y (x, y) + (k^2 - beta^2) psi_y (x, y) = 0 \
nabla^2 psi_z (x, y) + (k^2 - beta^2) psi_z (x, y) = 0
$

方程对应的分离变量法通解是
$
psi_i = (A cos(k_x x) + B sin(k_x x)) (C cos(k_y y) + D sin(k_y y)) \
k_x^2 + k_y^2 = k^2 - beta^2
$

同样地，对于磁场 $H = phi(x, y) e^(j (omega t - beta z))$ 而言，也有
$
nabla^2 phi_x (x, y) + (k^2 - beta^2) phi_x (x, y) = 0 \
nabla^2 phi_y (x, y) + (k^2 - beta^2) phi_y (x, y) = 0 \
nabla^2 phi_z (x, y) + (k^2 - beta^2) phi_z (x, y) = 0
$

方程对应的分离变量法通解同理。

=== 矩形规则波导的波型

==== 不同场量之间的推演关系

麦克斯韦方程表明
$
nabla times E = - mu (partial H) / (partial t) = - j omega mu H \
nabla times H = epsilon (partial E) / (partial t) = j omega epsilon E
$

其中 $E = psi e^(j (omega t - beta z)), H = phi e^(j (omega t - beta z))$。

旋度的表达式是
$
nabla times (P, Q, R) =
mat(
  hat(i), hat(j), hat(k);
  (partial / (partial x)), (partial / (partial y)), (partial / (partial z));
  P, Q, R;
)
$

按照这个表达式拆解 $E$ 和 $H$，然后整理可以得到
$
psi_x = -j / (k_c^2) (beta (partial psi_z) / (partial x) + omega mu (partial phi_z) / (partial y)) \
psi_y = -j / (k_c^2) (beta (partial psi_z) / (partial y) - omega mu (partial phi_z) / (partial x)) \
phi_x = j / (k_c^2) (omega epsilon (partial psi_z) / (partial y) - beta (partial phi_z) / (partial x)) \
phi_y = -j / (k_c^2) (omega epsilon (partial psi_z) / (partial x) + beta (partial phi_z) / (partial y))
$
其中 $k_c^2 = k^2 - beta^2$。

可以发现，若 $(psi_z, phi_z)$ 已知，则可以推导出其它的场量，进而解得波导内的电磁分布。

==== TM 波型

解第一组方程
$
nabla^2 psi_x (x, y) + k_c^2 psi_x (x, y) = 0 \
nabla^2 psi_y (x, y) + k_c^2 psi_y (x, y) = 0 \
nabla^2 psi_z (x, y) + k_c^2 psi_z (x, y) = 0
$

对于切向电场为 0 的电场限制条件，有
$
psi_z (0, y) = psi_z (a, y) = psi_z (x, 0) = psi_z (x, b) = 0
$

于是代入通解得到
$
psi_z = E_0 sin((m pi x) / a) sin((n pi y) / b)
$
且 $k_c^2 = ((m pi) / a)^2 + ((n pi) / b)^2; m, n >= 1$（若 $m$ 或 $n$ 取 0，正弦因子恒为零，只剩平凡解，故排除）。

如果令 $phi_z equiv 0$，那么可以直接导出其它所有的分量，即为
$
psi_x = -j (beta m pi) / (k_c^2 a) E_0 cos((m pi x) / a) sin((n pi y) / b) \
psi_y = -j (beta n pi) / (k_c^2 b) E_0 sin((m pi x) / a) cos((n pi y) / b) \
phi_x = j (omega epsilon n pi) / (k_c^2 b) E_0 sin((m pi x) / a) cos((n pi y) / b) \
phi_y = -j (omega epsilon m pi) / (k_c^2 a) E_0 cos((m pi x) / a) sin((n pi y) / b)
$

切向电场 $psi_y$（$x$ 壁）和 $psi_x$（$y$ 壁）因正弦因子在壁面上取 0，磁场法向分量 $phi_x$（$x$ 壁）和 $phi_y$（$y$ 壁）亦然，边界条件可以满足。

称这类 $phi_z equiv 0$ 的波型为 TM 波型，即横磁波（磁场没有纵向分量）。

==== TE 波型

解第二组方程
$
nabla^2 phi_x (x, y) + k_c^2 phi_x (x, y) = 0 \
nabla^2 phi_y (x, y) + k_c^2 phi_y (x, y) = 0 \
nabla^2 phi_z (x, y) + k_c^2 phi_z (x, y) = 0
$

对于切向电场为 0 的电场限制条件，注意 $psi_z$ 在壁面上处处切向、恒为 0，因此它沿壁面方向的导数也为 0。将推演关系代入壁面上切向分量 $psi_y$（$x$ 壁）和 $psi_x$（$y$ 壁）的限制条件，含 $psi_z$ 的项消失，条件转化为 $phi_z$ 在壁面上的法向导数为 0，即
$
cases(
  (partial phi_z) / (partial x) = 0 quad & (x = 0 "或" x = a),
  (partial phi_z) / (partial y) = 0 quad & (y = 0 "或" y = b)
)
$

于是代入通解得到
$
phi_z = H_0 cos((m pi x) / a) cos((n pi y) / b)
$
且 $k_c^2 = ((m pi) / a)^2 + ((n pi) / b)^2; m, n >= 0, (m, n) != (0, 0)$。

这里与 TM 波型不同，$m$ 或 $n$ 允许取 0，因为余弦因子退化为非零常数时解仍然非平凡；但 $m = n = 0$ 时 $phi_z$ 为常数，全部场量恒为 0，故 TM 波型不允许 $m$ 或 $n$ 为 0。

如果令 $psi_z equiv 0$，那么可以直接导出其它所有的分量，即为
$
phi_x = j (beta m pi) / (k_c^2 a) H_0 sin((m pi x) / a) cos((n pi y) / b) \
phi_y = j (beta n pi) / (k_c^2 b) H_0 cos((m pi x) / a) sin((n pi y) / b) \
psi_x = j (omega mu n pi) / (k_c^2 b) H_0 cos((m pi x) / a) sin((n pi y) / b) \
psi_y = -j (omega mu m pi) / (k_c^2 a) H_0 sin((m pi x) / a) cos((n pi y) / b)
$

可以逐壁验证：切向电场 $psi_y$（$x$ 壁）和 $psi_x$（$y$ 壁）因正弦因子在壁面上取 0（或恒为 0），磁场法向分量 $phi_x$（$x$ 壁）和 $phi_y$（$y$ 壁）亦然，边界条件全部自动满足；而 $phi_z$ 在壁上为切向分量，不必为零，它对应壁面电流。

称这类 $psi_z equiv 0$ 的波型为 TE 波型，即横电波（电场没有纵向分量）。

==== 混合波形

TM 波型是所有符合 $(psi_z, 0)$ 集合的解，TE 波型是所有符合 $(0, phi_z)$ 集合的解。根据电磁场的叠加特性，所以 $(psi_z, phi_z)$ 也将符合波导的传输模式，这便是混合波型。

综上所述，波导的传输模式共有三种，分别为 TM 波型、TE 波型和混合波型。其中，对于参数 $m, n$ 的 TM 或 TE 波型，写作 TMmn 或 TEmn。在矩形波导中，最常用的波型是 TE10 波型，即 $m = 1, n = 0$ 的 TE 波型。其原因稍后谈及。

=== 矩形规则波导传导波的性质

==== 传导波的相速，群速和波长

传导波的相速是等相位面的轴向移动速度
$
v_p = omega / beta
$

如果代入 $k = (2pi)/lambda, k_c = (2pi)/lambda_c, omega = (2pi v)/lambda$，则有
$
v_p = v / sqrt(1 - (lambda / lambda_c)^2)
$

群速是波包的轴向移动速度
$
v_g = (d omega) / (d beta)
$

通过将 $beta = sqrt(omega^2 mu epsilon - k_c^2)$，进行导数 $(d beta) / (d omega)$ 的计算
$
v_g = v sqrt(1 - (lambda / lambda_c)^2)
$

$v_g$ 是真实的信息传播速度，因为对于调制波形而言，其信息蕴含在包络中。

类似于自由空间中的电磁波#footnote[自由空间指的是均匀无耗媒质中自由传播的电磁波，这类电磁波在传播方向上不具有电场、磁场，也称为 TEM 波，电磁场与电磁波的知识表明 $Z_"TEM" = sqrt(mu / epsilon)$]，TE 和 TM 波也具有特征阻抗，特征阻抗是指定方向上电场与磁场的幅度比值，一些数学推导表明有
$
Z_"TM" = beta / (omega epsilon) \
Z_"TE" = (omega mu) / beta
$

如果代入 $beta = sqrt(k^2 - k_c^2)$，则有
$
Z_"TM" = sqrt(mu / epsilon) sqrt(1 - (lambda / lambda_c)^2) \
Z_"TE" = sqrt(mu / epsilon) / sqrt(1 - (lambda / lambda_c)^2)
$

==== 截止频率和波长

解亥姆霍次方程时，有
$
k_c^2 = k^2 - beta^2 = (m pi / a)^2 + (n pi / b)^2,
$

导出得到
$
beta^2 = omega^2 mu epsilon - (m pi / a)^2 - (n pi / b)^2
$

由于 $beta$ 是相位因子 $e^(j(omega t - beta z))$ 的参数，$beta$ 应当是实数，若 $beta^2 < 0$，导致 $beta$ 是虚数，那么波型会沿 $z$ 衰减，导致信号耗散。

所以，对于在波导中传播的，参数为 $m, n$ 的电磁波，其具备的下限频率为 $beta = 0$ 时
$
lambda_c  = (2 pi) / k^2 = 2 / sqrt( (m / a)^2 + (n / b)^2 ) \
f_c = 1 / (2 sqrt(mu epsilon)) sqrt( (m / a)^2 + (n / b)^2 )
$

所以顺带地，波导是一个高通滤波器。

不同 $m, n$ 参数对应的截止波长不同，常用的如下

- TE10, TE20, TE30 ...
  截止波长为 $2a, a, 2/3 a$

- TE01, TE02, TE03 ...
  截止波长为 $2b, b, 2/3 b$

- TE11, TM11
  截止波长为 $(2a) / sqrt(1 + (a / b)^2)$

这意味着，如果发射端发射的波长满足
$
max(a, 2b) < lambda < 2a
$
那么在波导中传播的电磁波只能是 TE10 模。这就是为什么 TE10 模是最常用的传输模式，也被称作主模，适当的腔体设计可以令波导中只存在 TE10 的波型。

==== 主模 TE10

TE10 是 $m = 1, n = 0$ 的 TE 波型，参考 TE 波型的通解 $phi_z = H_0 cos((m pi x) / a) cos((n pi y) / b)$，有主模的表达式
$
phi_z = H_0 cos((pi x) / a) \
H_z = hat(z) H_0 cos((pi x) / a) e^(j (omega t - beta z))
$

此外，根据 $k_c^2 = ((m pi)/a)^2 + ((n pi)/b)^2$，还可以导出
$
E_x = 0 \
E_y = hat(y) -j (omega mu pi) / ((pi/a)^2 a) H_0 sin((m pi x) / a) = -j (omega mu a) / pi H_0 sin((pi x) / a) e^(j (omega t - beta z)) \
H_x = j (beta a) / pi H_0 sin(pi / a x) e^(j (omega t - beta z)) \
H_y = 0
$

==== 电场/磁场的激励/耦合

激励装置是在波导中产生，建立所需波型的装置；耦合是在波导中取出发来波型的装置。常用的激励有探针激励，线环激励；常用的耦合有孔耦合。

探针相当于单极天线，同轴线的内导体穿过腔体壁伸入波导，作为一个以腔体壁为地面的四分之一波长单极天线，并以底面为镜像构造得到半波阵子天线。

一些数学证明表明，如果将一个探针单独置于波导电场最强处（长边底面中心），那么该探针会主要激励出 TE10 波型；长边底面有两根对称探针则是 TE20 波型。

线环的工作原理类似磁偶极子，当其置于短边腔体壁并具备终端开口，开口截面和横截面平行，那么其也可以激励 TE10 波型。

如果在波导的壁上开个小孔，那么可以通过孔处的电场或磁场感应传导波的强度。以 TE10 为例，将一个小孔开在公共窄壁上，那么可以在此感受到磁场激励；开在公共宽壁上将带来电场激励（或磁场激励）。

=== 其它形状的波导及其性质

以下介绍其它常见的波导种类，并列举其重要性质，但不会再和上文一样作详细推演。

==== 圆形波导

圆形波导采用圆柱坐标系（$z$ 指向传播方向，$r, phi$ 在横截面上）表达其场分量，同样的求解导出有

对于 TM 波（$H_z = 0$）
$
E_z = E_0 J_m (K_c r) cos(m phi) \
E_r = -j (beta / K_c) E_0 J_m' (K_c r) cos(m phi) \
E_phi = j (beta m / (K_c^2 r)) E_0 J_m (K_c r) sin(m phi) \
H_r = -j (omega epsilon m / (K_c^2 r)) E_0 J_m (K_c r) sin(m phi) \
H_phi = -j (omega epsilon / K_c) E_0 J_m' (K_c r) cos(m phi)
$
其中 $J_m (K_c r)$ 是第一类贝塞尔函数，$K_c$ 与矩形波导处相同，满足 $K_c^2 = k^2 - beta^2$。#footnote[在圆柱坐标系下对纵向场分量分离变量，角向方程要求场量是 $phi$ 的单值周期函数，周期为 $2pi$，故 $m$ 只能取非负整数，解为 $cos(m phi)$、$sin(m phi)$；径向方程是 $m$ 阶贝塞尔方程，它在 $r = 0$ 处有限的解是第一类贝塞尔函数 $J_m$（第二类贝塞尔函数在原点发散，被舍去）。]$J_m '$ 是其对径向坐标的导数，各分量省略了公共因子 $e^(j (omega t - beta z))$。由于圆波导具有旋转对称性，$cos(m phi)$ 与 $sin(m phi)$ 的任意线性组合都是解，二者场结构相同、仅极化取向不同，下文一律取 $cos(m phi)$。

要令边界条件 $E_z = 0, E_phi = 0$（切向电场为 0）满足，总是有 $J_m(K_c R) = 0$，即 $K_c R = j_(m n)$，其中 $j_(m n)$ 是 $m$ 阶贝塞尔函数的第 $n$ 个零点。

由此得到 TMmn 波形，$m, n$ 满足 $m = 0, 1, 2, dots.c$ 且 $n = 1, 2, 3, dots.c$（与矩形波导的 TM 波型不同，此处 $m$ 允许取 0，因为 $J_0$ 不恒为零，解仍非平凡；而贝塞尔函数的零点从第 1 个开始编号，故 $n$ 不取 0），且截止波长
$
lambda_c = (2pi) / K_c = (2pi R) / j_(m n)
$

典型地，对于 TM01, TM11, TM12, TM21，它们的截止波长为

- TM01（$j_(01) = 2.405$）截止波长为 $2.61 R$
- TM11（$j_(11) = 3.832$）截止波长为 $1.64 R$
- TM12（$j_(12) = 7.016$）截止波长为 $0.90 R$
- TM21（$j_(21) = 5.136$）截止波长为 $1.22 R$

对于 TE 波（$E_z = 0$）
$
H_z = H_0 J_m (K_c r) cos(m phi) \
H_r = -j (beta / K_c) H_0 J_m' (K_c r) cos(m phi) \
H_phi = j (beta m / (K_c^2 r)) H_0 J_m (K_c r) sin(m phi) \
E_r = j (omega mu m / (K_c^2 r)) H_0 J_m (K_c r) sin(m phi) \
E_phi = j (omega mu / K_c) H_0 J_m' (K_c r) cos(m phi)
$

对于 TE 波，$E_z equiv 0$ 自动满足，壁面上待限制的切向电场只剩 $E_phi$（$E_r$ 是壁面的法向分量，不受限制），代入 $E_phi$ 的表达式，边界条件化为
$
J_m' (K_c R) = 0 quad -> quad K_c R = j_(m n)'
$
其中 $j_(m n)'$ 是 $m$ 阶贝塞尔函数的导数 $J_m '$ 的第 $n$ 个非零零点（$J_0 '$ 的零根 $K_c = 0$ 对应场量恒为零的平凡解，被排除），$m, n$ 的取值范围与 TM 波型相同，截止波长为
$
lambda_c = (2pi R) / j_(m n)'
$

典型地，对于 TE11, TE21, TE01, TE31，它们的截止波长为

- TE11（$j_(11)' = 1.841$）截止波长为 $3.41 R$
- TE21（$j_(21)' = 3.054$）截止波长为 $2.06 R$
- TE01（$j_(01)' = 3.832$）截止波长为 $1.64 R$
- TE31（$j_(31)' = 4.201$）截止波长为 $1.50 R$

将各波型按截止波长从大到小排列，有
$
"TE11" (3.41 R) > "TM01" (2.61 R) > "TE21" (2.06 R) > "TE01" = "TM11" (1.64 R) > ...
$

可见圆波导的主模是 TE11，当 $2.61 R < lambda < 3.41 R$ 时波导中只有 TE11 传输，这就是它的单模工作区；给定工作波长时，应取半径 $lambda / 3.41 < R < lambda / 2.61$。相速、群速与波阻抗的表达式与矩形波导处的推导完全一致（它们只依赖 $K_c$ 或 $lambda_c$），代入对应波型的截止波长即可使用。

==== 同轴线波导

相较于前几种波导，同轴线的特殊之处在于其同时具备内导体和外导体，一些数学推演指出同轴线可以在介质中传导 TEM 波（$E_z = 0; H_z = 0$），且对该波型的截止频率无穷大。

TEM 波的电场方向为径向，磁场方向为角向，表达式为
$
E_r = sqrt(mu / epsilon) I_0 / (2 pi r) e^(-j beta z) \
H_phi = I_0 / (2 pi r) e^(-j beta z)
$
可以由安培环路定理和高斯定理导出。上述表达式也表明 TEM 波不具备截止频率，TEM 波毫无疑问是同轴线中的主模。

同轴线中也具有高次模，例如 TE01, TE11, TM01, TM11，不希望这些高次模出现在同轴线中，因此需要合理选择同轴线尺寸，一个大概的选择原则是，对于内外半径为 $a, b$，最小传输波长为 $lambda_"min"$ 的系统，推荐满足
$
a + b <= lambda_"min" / pi
$

== 平面传输线


#line(length: 100%)

以下内容亟待整理

== 传输线变压器

传输线变压器是一种特殊的耦合元器件，通过将传输线绕在磁芯上所构成。

#figure(image("images/传输线变压器与魔T混合网络-1.png", width: 75%),
  caption: [
    传输线变压器的图例和实物图
  ]
)

在合适的工作频率下，传输线变压器上的传输线具有*两条线上输入电压和输出电压相同、两条线上电流大小相等且反向的特性*，即

$
  cases(
    v_13 = v_24 = v,
    i_12 = -i_34 = i,
  )
$

利用这个特性，可以构建如下的具有一定功能的拓扑。

=== 倒相器

#figure(image("images/传输线变压器与魔T混合网络-2.png", width: 55%),
  caption: [
    传输线变压器构成的倒相器
  ]
)

负载 $R_L$ 上的电压和信号源的电压相位相反。

=== 阻抗变换网络

#figure(image("images/传输线变压器与魔T混合网络-3.png", width: 95%),
  caption: [
    传输线变压器构成的阻抗变换网络
  ]
)

以 4:1 变换网络为例，设负载处的电压为 $v_2 = v_0$，流过负载的电流为 $2i$；那么出于 $v_3$ 和 $v_2$ 短接，那么应当有
$
  v_3 = v_2
$

而因为传输线变压器的特性，有
$
  v_13 = v_24, v_14 = v_12 + v_34 = v_13 + v_24 = 2v_24 = 2v
$

所以从 13 口看入的输入电阻阻值应当为
$
  R_i = (2v) / i = 4 v / (2i) = 4 R_L
$

=== 魔 T 混合网络

#figure(image("images/传输线变压器与魔T混合网络-4.png", width: 85%),
  caption: [
    传输线变压器构成的阻抗变换网络
  ]
)

魔 T 混合网络是一种可以实现信号功率的合成与分配的网络结构。在射频电路中有着广泛的应用。

观察上面的网络结构，注意 $R_c$ 和 $R_d$，现推导它们的工作状态

列写节点方程，所以有
$
  cases(
    i_d = 1 / 2 (i_a + i_b),
    i = 1 / 2 (i_a - i_b),
    i_c = 2i
  )
$

由 KVL，可以知道 $v = v_d / 2$；然后推导出他们和输入信号 $v_a, v_b$ 之间的关系
$
  cases(
    v_a = 1 / 2 i_d R_d + 2i R_c,
    v_b = 1 / 2 i_d R_d - 2i R_c
  )
$

所以最后可以推导出
$
  cases(
    i_a = v_a (R_d / 4 + R_c) / (R_d R_c) - v_b (R_d / 4 - R_c) / (R_d R_c),
    i_b = v_b (R_d / 4 + R_c) / (R_d R_c) - v_a (R_d / 4 - R_c) / (R_d R_c)
  )
$

观察该式，可以发现以下特点

- 当 $v_a = v_b = v$，输入信号等幅反相#footnote[注意：图中的 $v_b$ 输入极中，正极在地，负极在信号线，所以 $v_a = v_b$ 实际上表示信号反相。]，此时有
$
  i_a = i_b = (2v) / R_d
$

此时所有功率全部由 $R_d$ 消耗，与 $R_c$ 无关，且两端分别的等效输入电阻都为 $R_d / 2$。

- 当 $v_a = -v_b = v$，输入信号等幅同相，此时有
$
  i_a = -i_b = v / (2R_c)
$

此时所有功率全部由 $R_c$ 消耗，与 $R_d$ 无关，且两端分别的等效输入电阻都为 $2R_c$。

特殊地，如果控制 $R_d = 4 R_c$，那么无论输入信号之间存在何种关系，总有式子的后项为 0，即 $i_a, i_b$ 分别只和 $v_a, v_b$ 有关，互不影响。

因此，我们称 $R_d = 4 R_c$ 为该网络的隔离条件，它使得两输入端口的输入电阻相互隔离，互不影响。

#figure(image("images/传输线变压器与魔T混合网络-5.png", width: 55%),
  caption: [
    双传输线变压器构成的魔 T 混合网络变种
  ]
)

该拓扑具有上图的常见变种，它的参数不再做详细推导，在此直接列出

- 同相 $v_a = v_b = v$ 时，输入等效负载
$
  R_i = 2 R_c
$

- 反相 $v_a = -v_b = v$ 时，输入等效负载
$
  R_i = 2 R_d
$

- 隔离条件为 $R_d = R_c$。

出色的隔离与变换能力，使得魔 T 混合网络可以轻易地将多个放大器输出合并到目标负载上，且实现阻抗匹配，这使得它可以用作一个良好的功率合成器。

#figure(image("images/传输线变压器与魔T混合网络-6.png", width: 95%),
  caption: [
    功率合成电路
  ]
)

