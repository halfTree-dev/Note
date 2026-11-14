#import "../../../lib.typ": theorem, definition, example, chapter-style
#show: chapter-style

== 天线技术

=== 电磁场的边界条件

令 $n$ 是由介质 1 指向介质 2 的分界面法向量，那么
$
cases(
  n times (E_2 - E_1) = 0,
  n dot (D_2 - D_1) = 0,
  n times (H_2 - H_1) = 0,
  n dot (B_2 - B_1) = 0
)
$

折射定律表明
$
n_1 sin theta_1 = n_2 sin theta_2
$

其中 $n = sqrt(mu_r epsilon_r)$。

=== 天线的四个区域

- 天线区（第一菲涅尔区）
$
R <= L/2
$
该区域需要保持净空。

- 无功近场区
$
R <= 0.62 sqrt(L^3 / lambda)
$
该区域的坡印廷矢量径向分量很小，以无功功率为主；

- 菲涅尔区域
$
0.62 sqrt(L^3 / lambda) <= R <= (2 L^2)/lambda
$
由于不满足远场条件，此区域中辐射方向图有关 $r$ 变化

- 夫琅禾费区
$
R >= (2 L^2)/lambda
$
此区域辐射方向不随距离改变，大多数单元天线工作在该区域。

=== 求解各向同性天线辐射的总功率

自由空间的本质阻抗定义为#footnote[TMmn 或 TEmn 波型的本质阻抗计算公式不同，参考波导介绍章节。]
$
eta = sqrt(mu / epsilon) = abs(E) / abs(H) = 120pi approx 377 "(Ohm)"
$

设某各向同性天线的辐射电场强度为
$
E_r = 2/r exp(-j beta r) a_theta "(V/m)"
$

那么对应的磁场强度就是
$
H_r = E_r / eta = 2/(eta r) exp(-j beta r) a_phi "(A/m)"
$

对应的功率密度为 $1/2 E_r H_r^*$ ，即
$
W(r) = (5.3 times 10^(-3)) / r^2 a_r "(W/m^2)"
$

=== 电偶极子天线

假设电偶极子的中心位于原点，以 $z$ 轴为偶极子轴线，电流正方向为 $+z$ 方向；$phi$ 方向定义为在 $"xOy"$ 平面内从 $x$ 轴正方向到 $y$ 轴正方向的夹角，$theta$ 方向定义为从 $z$ 轴正方向到 $"xOy"$ 平面的夹角，那么电偶极子在近场和远场的电场和磁场分布情况如下

- 近区场，$k R << 1$

$
  E_R = -j frac(I l cos theta, 2 pi omega epsilon R^3) \
  E_theta = -j frac(I l sin theta, 4 pi omega epsilon R^3) \
  H_phi = (I l sin theta) / (4 pi R^2)
$

其中 $l$ 是偶极子长度，$I$ 是电流幅值，$R$ 是距离偶极子中心的距离，$omega$ 是电磁波的角频率。在近场区，由于 $E_theta$ 和 $H_phi$ 的相位差为 $pi / 2$，所以电偶极子近场区的向外传播平均坡印廷矢量几乎为 0。

- 远区场，$k R >> 1$

$
E_R = 0 \
E_theta = j frac(I l eta sin theta, 2 lambda R) e^(-j k R) = (E_0 sin theta) / R e^(-j k R) \
H_phi = j frac(I l sin theta, 2 lambda R) e^(-j k R)
$

由此还可以得到电偶极子远场区的平均坡印廷矢量为
$
S_"av" = 1/2 E_theta H_phi^* = 1/2 eta ((I l) / (2 lambda R))^2 sin^2(theta) hat(a_r)
$

由此计算总辐射功率，首先了解到
$
S_"av" = (E_0^2 sin^2 theta) / (2 eta R^2)
$

求半径为 $r$ 的球面上的积分为辐射功率
$
P = integral_0^(2pi) d phi integral_0^pi d theta R^2 sin theta S_"av" = E_0^2 / (2 eta) integral_0^(2pi) d phi integral_0^pi d theta sin^3 theta = (4pi E_0^2) / (3 eta) approx 0.0111 E_0^2
$

=== Friis 传输公式

回顾增益的定义，增益 $G$ 与效率因子 $eta$ 和方向性系数 $D(theta, phi)$ 有关
$
G = eta D(theta, phi)
$

方向性系数定义为天线在某方向上的功率密度和同发射功率全向天线在该点功率密度的比值
$
D = (S_"av" (theta, phi)) / (P_r div (4 pi R^2))
$

也定义为辐射强度之比
$
D = U(theta, phi) / U_"avg"
$
其中辐射强度 $U = r^2 abs(S_"av")$，$U_"avg"$ 定义为辐射面上的平均辐射强度。

Friis 传输公式表明，当天线之间的距离已知，增益明确，则有 RX 端接收功率和 TX 端发射功率的关系
$
P_r = P_t G_t G_r lambda^2 / (16 pi^2 R^2)
$

传输距离越长，工作频率越低，增益越低，接收机的接受功率越小。

=== N 元均匀直线阵

当信号到达 N 元均匀直线阵，不同的天线在不同时刻接收到信号，这些信号之间具有相位差，阵因子描述所有天线的复数贡献加和。
$
"AF" = 1 + e^(j phi) + e^(j 2 phi) + ... + e^(j (N-1) phi) = frac(1 - e^(j N phi), 1 - e^(j phi)) = e^(j (N-1) phi / 2) frac(sin(N phi / 2), sin(phi / 2))
$

其中 $phi$ 是相邻阵元的相位差
$
phi = ((2pi)/lambda) d sin(theta) = k d sin theta
$

如果 N 元均匀直线阵是 TX，相邻阵元激励之间有递进相移，有
$
phi = k d sin theta + delta
$

边射阵指的是 $theta = 0 "或" pi$ 的工作情景，端射阵指的是 $theta = plus.minus pi/2$ 的工作情景，前者所有单元同相馈电，后者所有单元应当依次延迟 $minus.plus k d$ 馈电。

信号迎角介于两者中间的被称作斜射阵。

对于阵因子 $"AF" = e^(j (N-1) phi / 2) frac(sin(N phi / 2), sin(phi / 2))$，主要关注其零点（Nulls），最大值（Maxima），和主瓣（Main Lobe）波束宽度

零点指代分子为 0 但分母不为 0 的点，也就是
$
phi_n = 2 pi n / N, n = 1, 2, ..., N-1
$

最大值包含主极大和旁瓣极大，主极大出现在
$
phi = 0
$
此时阵因子为 N。

旁瓣极大近似出现在分子取极大的情况下，对应
$
phi_m = ((2m + 1) pi) / N
$

主瓣波束宽度指代阵因子的主瓣的两个半功率点之间的角度
$
"HPBW" = abs(theta_(+) - theta_(-))
$

=== 瑞利信道

当环境是富散射、无视距路径的时，接收到的信号是大量独立散射回波的叠加，其包络服从瑞利分布。
$
p(r) = r / sigma^2 e^(- r^2 / (2 sigma^2)), r >= 0
$

瑞利分布的均值是 $sigma sqrt(pi / 2)$，方差为 $(4 - pi)/2 sigma^2$。

瑞利分布描述的是窄带高斯噪声的包络分布，所以可以借助瑞利分布的表达式，计算指定标准差 $sigma$ 的瑞利信道的包络超越阈值的概率。

例如对于 $sigma = 0.003 "V"$ 的瑞利信道，包络超越 $0.005 "V"$ 的概率是
$
P(r >= 0.005) = integral_(0.005)^(oo) r / sigma^2 e^(- r^2 / (2 sigma^2)) d r
$

当接收端的接收功率降低到阈值以下，那么信噪比将显然不足，接收端进入“中断”状态，中断概率有计算公式，当阈值功率是 $P_"th"$，平均接受功率为 $p_0$ 时，应当有
$
P(p <= P_"th") = integral_0^(P_"th") 1/p_0 e^(-p/p_0) d p
$
其中 $f(p) = 1/p_0 e^(-p/p_0)$ 是瑞利信道的瞬时功率的概率密度。基于平均功率 $p_0 = E[p] = E[r^2] = 2 sigma^2$ 变量代换推断得到。

=== 均衡器

均衡器的目的是当信道的频率响应不平坦时，通过均衡器的补偿，使得接收端的信号的频率响应更加平坦，抑制频率选择性衰落。

例如，对于冲激响应为 $h(t) = 0.2 delta(t) + 0.3 delta(t - T)$ 的信道，其频率响应为
$
H(f) = 0.2 + 0.3 e^(-j 2 pi f T)
$

均衡器响应是
$
H_eq (f) = 1 / (H^* (-f)) = 1 / (0.2 + 0.3 e^(j 2 pi f T))
$

=== 分集接收

分集指代同时传送或接受多个信息，以减小信号的衰减深度和持续时间。

天线空间分集：多个信息通过多根接收天线；

极化分集：通过一对正交极化传递信息、或者左/右旋圆极化传递信息。这可以由不同选择性的天线来接受。

频率分集：通过不同频率传递信息，在接收端通过多个接收机接受信息。

时间分集：通过时分多址/码分多址传递信息。

=== 信道编码

信道编码引入冗余信息，以便在接收端通过解码器来纠正错误。主要分为两类：检错码和纠错码。

检错码（也称自动重发请求，ARQ）；

纠错码（也称前向纠错，FEC）；

Turbo 码。

=== MIMO

MIMO 指多输入多输出，TX 和 RX 端都有多个天线阵元，即多发多收。

=== MUSIC 到达角估计

MUSIC 意指多重信号分类（Multiple Signal Classification），是 Schmidt 提出的子空间型到达角估计方法。它与 MMSE 波束形成开采同一块矿石——相关矩阵 $R_"xx"$——但 MMSE 对 $R$ 求逆得到权值，MUSIC 对 $R$ 做特征分解得到角度。

设 $K$ 个互不相关的窄带信号（$K < N$）分别从 $theta_1, ..., theta_K$ 入射，把接收模型写成矩阵形式
$
x(n) = A s(n) + n(n), quad A = [a(theta_1), ..., a(theta_K)]
$
其中 $A$（$N times K$）是阵列流形矩阵。相关矩阵为
$
R_"xx" = A P A^H + sigma^2 I, quad P = E[s s^H] = "diag"(P_1, ..., P_K)
$
$A P A^H$ 是 $K$ 个秩 1 外积的加权和，秩为 $K$；再加 $sigma^2 I$ 相当于把所有特征值平移 $sigma^2$，特征矢量不变。于是 $R_"xx"$ 的特征谱分为两段：

- 信号特征值 $lambda_i = mu_i + sigma^2$（$mu_i > 0$ 为 $A P A^H$ 的非零特征值），共 $K$ 个，对应特征矢量张成信号子空间 $S$。由 $A P A^H v = mu v, mu > 0$ 得 $v = 1/mu dot A (P A^H v) in "span"(A)$，故 $S = "span"(A)$；
- 噪声特征值 $lambda = sigma^2$，共 $N - K$ 个，对应特征矢量张成噪声子空间 $U_n = "span"(A)^perp$。

正交性定理是 MUSIC 的核心：设 $u in U_n$，由 $R_"xx" u = sigma^2 u$ 得 $A P A^H u = 0$，于是
$
u^H A P A^H u = norm(P^(1\/2) A^H u)^2 = 0 arrow A^H u = 0
$
即全部真实导向矢量与噪声子空间正交。据此构造 MUSIC 伪谱
$
P_"MUSIC" (theta) = 1 / (a^H (theta) U_n U_n^H a(theta))
$
其中 $U_n U_n^H$ 是到噪声子空间的正交投影矩阵。$theta$ 扫到真实 $theta_i$ 时分母趋于零，伪谱出现尖峰，$K$ 个峰位即 $K$ 个 DOA 估计。

算法流程：
+ 采集 $M$ 个快拍，估计样本相关矩阵 $hat(R) = 1/M sum_(n=1)^M x(n) x^H (n)$；
+ 对 $hat(R)$ 做特征分解；
+ 估计信源数 $K$（特征值悬崖或 AIC/MDL 准则），划分信号/噪声子空间；
+ 计算伪谱 $P_"MUSIC" (theta)$；
+ 搜索最大的 $K$ 个峰，读出角度。

数值例子：设 $N = 2$、$d = lambda\/2$、单源 $theta_1 = 30 degree$、$P_1 = 1$、$sigma^2 = 0.1$，则
$
R_"xx" = a a^H + 0.1 I = mat(1.1, -j; j, 1.1)
$
特征值为 $2.1 = N P_1 + sigma^2$ 与 $0.1 = sigma^2$，噪声特征矢量 $u = [j, 1]^T \/ sqrt(2)$，验证 $a^H (30 degree) u = (j - j)\/sqrt(2) = 0$。伪谱分母
$
norm(a^H (theta) u)^2 = 1 - sin(pi sin theta)
$
在 $sin theta = 1\/2$ 时为零，伪谱于 $theta = 30 degree$ 出现无穷尖峰；但 $theta = 150 degree$ 同样为零——均匀直线阵只观测 $sin theta$，存在固有的镜像模糊（$plus.minus theta$ 不可分辨），需非对称阵形或几何先验消除。

注意事项：
- 有限快拍时 $hat(R) != R$，正交性只是近似成立，伪谱峰变为有限高；信噪比过低或快拍过少时峰被淹没；
- 相干多径使 $P$ 秩亏（秩 $r < K$），信号子空间维数缩水，部分导向矢量落入噪声子空间，正交性破坏；需空间平滑或前后向平均解相干；
- 阵列流形需精确校准，信源数 $K$ 需已知或被正确估计，且必须 $K < N$；
- 伪谱只是定位函数而非功率谱，峰高无功率意义；
- 分辨率不受波束宽度限制（超分辨），优于常规波束形成与 Capon 波束，代价是 $O(N^3)$ 特征分解加谱峰搜索，这也是 ESPRIT 免搜索改进的动机。

=== ESPRIT 到达角估计

ESPRIT 意指借助旋转不变技术估计信号参数（Estimation of Signal Parameters via Rotational Invariance Techniques）。它继承 MUSIC 的子空间思想，但把"谱峰搜索"换成"解方程"：到达角直接从一个小矩阵的特征值相位中读出。

ESPRIT 要求阵列可分解为两个相互平移的相同子阵。对 $N$ 元均匀直线阵，取前 $N-1$ 个和后 $N-1$ 个阵元构成双子阵，用选择矩阵表示
$
x_1 (n) = F_1 x(n), quad x_2 (n) = F_2 x(n), quad F_1 = mat(I_(N-1), 0), quad F_2 = mat(0, I_(N-1))
$
由导向矢量的 Vandermonde 结构，两个子阵的流形矩阵满足旋转不变性
$
A_2 = A_1 Phi, quad Phi = "diag"(e^(j phi_1), ..., e^(j phi_K)), quad phi_i = k d sin theta_i
$
即子阵平移一个阵元间距，等价于给每个源的导向矢量乘一个复标量——全部到达角信息都编码在 $Phi$ 对角元的相位里。

对全阵相关矩阵做特征分解取信号子空间 $U_s$（$N times K$）。由 $"span"(U_s) = "span"(A)$，存在可逆矩阵 $T$ 使 $U_s = A T$。用选择矩阵截取两个子阵的信号子空间：
$
U_1 = F_1 U_s = A_1 T, quad U_2 = F_2 U_s = A_2 T = A_1 Phi T
$
若 $U_2 = U_1 Psi$，代入得 $A_1 T Psi = A_1 Phi T$，由 $A_1$ 列满秩消去 $A_1$，得
$
T Psi = Phi T quad arrow quad Psi = T^(-1) Phi T
$
即 $Psi$ 与 $Phi$ 相似，特征值相同：$Psi$ 的特征值就是 $e^(j phi_i)$，无需任何谱峰搜索。

算法流程（LS-ESPRIT）：
+ 估计 $hat(R)$，特征分解，取信号子空间 $U_s$；
+ 截取 $U_1 = F_1 U_s$、$U_2 = F_2 U_s$；
+ 解方程 $U_1 Psi = U_2$。有限快拍下方程不相容，取最小二乘解 $Psi = (U_1^H U_1)^(-1) U_1^H U_2$；若同时顾及 $U_1$、$U_2$ 双方的扰动则用总体最小二乘（TLS-ESPRIT），低信噪比性能更好；
+ 特征分解 $Psi$，得特征值 $hat(lambda)_i$（近似单位模）；
+ 读相位得角度
$
theta_i = arcsin(arg(hat(lambda)_i) \/ (k d))
$
当 $d = lambda\/2$ 时 $k d = pi$，相位与角度一一对应，这也是半波长间距在此处的新身份：相位解卷绕条件。

数值例子：沿用 $N = 2$、单源 $theta_1 = 30 degree$ 的设定，信号特征矢量 $u_s = [1, j]^T \/ sqrt(2)$，截取得标量 $U_1 = 1\/sqrt(2)$、$U_2 = j\/sqrt(2)$，则
$
Psi = U_2 \/ U_1 = j = e^(j pi\/2) = e^(j pi sin 30 degree)
$
读出 $theta_1 = arcsin((pi\/2)\/pi) = 30 degree$。三行算完，且全程未使用噪声子空间。

与 MUSIC 的比较：
- ESPRIT 免谱峰搜索、无网格量化误差，计算集中于一次 $O(N^3)$ 特征分解加 $K times K$ 小矩阵运算；MUSIC 需逐网格点计算投影，二维测向还需二维搜索与峰配对，而 ESPRIT 的特征值天然自带配对；
- ESPRIT 要求平移不变阵形（重叠双子阵），且子阵各自须满足 $N - 1 >= K + 1$，即 $N >= K + 2$，比 MUSIC 多用一个阵元；MUSIC 适用于任意已校准阵形；
- ESPRIT 对两子阵间的增益/相位失配敏感（直接污染特征值相位），MUSIC 对整个流形的校准误差敏感；
- 二者共享同一子空间结构，同样受相干源与信源数估计错误的影响，空间平滑等补救措施通用。

=== 最小均方误差算法

这是一种优化天线阵权值的方法，总的来说，$N$ 元阵的接受向量（Snapshot）是
$
x(n) = s(n) dot a(theta_s) + sum_i u_i (n) a(theta_i) + n(n)
$

其中，$a(theta)$ 是天线阵的导向矢量
$
a(theta) = [1, e^(j k d sin theta), ..., e^(j (N-1) k d sin theta)]
$

$theta_s$ 是信号到达角，$theta_i$ 是干扰到达角，$n(n)$ 是噪声，$u_i (n)$ 是干扰信号，$s(n)$ 是信号。

阵列加权求和将得到天线阵的输出信号 $y(n)$
$
y(n) = w^H x(n)
$
$w$ 是天线阵的权值矢量。阵因子的定义即为 $"AF"(theta) = w^H a(theta)$。

如果令参考信号 $d(n)$ 和实际信号 $y(n)$ 之间的误差为 $e(n)$，则有
$
e(n) = d(n) - y(n)
$
希望误差的均方 $J(w) = E[|e(n)|^2]$ 最小，这就是最小均方误差（MMSE）准则。将 $e(n) = d(n) - w^H x(n)$ 代入展开，得
$
J(w) = E[|d(n)|^2] - p^H w - w^H p + w^H R w = E[|d(n)|^2] - 2 "Re"(w^H p) + w^H R w
$
其中出现了三组统计量：期望信号功率 $E[|d(n)|^2]$；天线阵接收相关矩阵
$
R = E[x(n) x^H (n)] = P_s a(theta_s) a^H (theta_s) + sum_i P_i a(theta_i) a^H (theta_i) + sigma^2 I
$
以及接收向量与期望信号的互相关向量（设 $d(n)$ 与干扰、噪声不相关）
$
p = E[x(n) d^* (n)] = P_s a(theta_s)
$

$J(w)$ 是关于 $w$ 的开口向上的二次型（碗状曲面）。令梯度为零
$
nabla_(w^*) J = R w - p = 0
$
得到 Wiener-Hopf 方程 $R w_o = p$，故最优权值（维纳解）为
$
w_o = R^(-1) p
$
对应的最小均方误差为
$
J_min = E[|d(n)|^2] - p^H R^(-1) p
$

维纳解要求预先已知 $R$ 与 $p$，而真实环境的相关矩阵未知且时变，直接求逆的计算量也达到 $O(N^3)$。最陡下降法
$
w(n+1) = w(n) - mu (R w(n) - p)
$
仍需已知 $R$。LMS（Least Mean Squares）算法用单快拍计算的 $-x(n) e^* (n)$ 代替集平均梯度 $-(R w(n) - p)$——前者是后者的无偏估计——得到迭代公式
$
w(n+1) = w(n) + mu x(n) e^* (n)
$
即"新权值 = 旧权值 + 步长 times 误差 times 输入"。每步仅 $O(N)$ 次乘加，无需任何先验统计量，从任意初值出发即可在线逼近维纳解。均值意义下收敛的充分条件为
$
0 < mu < 2 / lambda_max (R)
$
工程上常用更强但易验证的条件 $0 < mu < 2 / "tr"(R) = 2 / (N P_in)$，其中 $P_in$ 是单个阵元的输入总功率。$mu$ 越大收敛越快，但稳态权值在碗底的抖动越剧烈，超量均方误差（失配 $M approx mu "tr"(R)$）越大，需要在收敛速度与稳态精度之间折中；干扰越强时特征值扩散度 $lambda_max \/ lambda_min$ 越大，各权值分量的收敛速度差异越大，总体收敛越慢。

由于 $w_o = P_s R^(-1) a(theta_s) prop R^(-1) a(theta_s)$，MMSE 权值与下一节最小方差算法（MVDR）的解只差一个标量增益：以参考信号为目标的 MMSE 波束形成器同时最大化输出 SINR。特别地，若不存在干扰，由矩阵求逆引理可得 $w_o prop a(theta_s)$，即退化为对期望方向信号共轭同相叠加的常规波束形成器。

=== 最小方差算法