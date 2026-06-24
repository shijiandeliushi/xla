/* 飞腾派 LLM 推理关键算子基准测试
 * 编译: aarch64-linux-gnu-g++ -O2 -march=armv8-a -o benchmark_phytium benchmark_phytium.cc
 * 运行: ./benchmark_phytium
 */
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <algorithm>
#include <cmath>

static double now_sec() {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return ts.tv_sec + ts.tv_nsec * 1e-9;
}

// ====== GEMM: C[M][N] = A[M][K] * B[K][N] ======
// 朴素实现作为基线
void gemm_naive(const float* A, const float* B, float* C,
                int M, int N, int K) {
  memset(C, 0, M * N * sizeof(float));
  for (int i = 0; i < M; i++) {
    for (int j = 0; j < N; j++) {
      float sum = 0;
      for (int k = 0; k < K; k++) {
        sum += A[i * K + k] * B[k * N + j];
      }
      C[i * N + j] = sum;
    }
  }
}

// ====== LayerNorm ======
void layernorm_naive(const float* input, const float* gamma, const float* beta,
                     float* output, int rows, int cols, float eps = 1e-5f) {
  for (int i = 0; i < rows; i++) {
    // 计算均值
    float mean = 0;
    for (int j = 0; j < cols; j++) {
      mean += input[i * cols + j];
    }
    mean /= cols;

    // 计算方差
    float var = 0;
    for (int j = 0; j < cols; j++) {
      float diff = input[i * cols + j] - mean;
      var += diff * diff;
    }
    var /= cols;

    // 归一化 + 缩放
    float inv_std = 1.0f / sqrtf(var + eps);
    for (int j = 0; j < cols; j++) {
      output[i * cols + j] = (input[i * cols + j] - mean) * inv_std * gamma[j] + beta[j];
    }
  }
}

// ====== GELU (element-wise) ======
void gelu_naive(const float* input, float* output, int n) {
  for (int i = 0; i < n; i++) {
    float x = input[i];
    // GELU 近似: 0.5*x*(1+tanh(sqrt(2/pi)*(x+0.044715*x^3)))
    float cube = x * x * x;
    float inner = 0.7978845608f * (x + 0.044715f * cube);
    output[i] = 0.5f * x * (1.0f + tanhf(inner));
  }
}

// ====== Softmax ======
void softmax_naive(const float* input, float* output, int rows, int cols) {
  for (int i = 0; i < rows; i++) {
    // 找最大值（数值稳定）
    float max_val = input[i * cols];
    for (int j = 1; j < cols; j++) {
      max_val = std::max(max_val, input[i * cols + j]);
    }
    // exp + sum
    float sum = 0;
    for (int j = 0; j < cols; j++) {
      output[i * cols + j] = expf(input[i * cols + j] - max_val);
      sum += output[i * cols + j];
    }
    // 归一化
    for (int j = 0; j < cols; j++) {
      output[i * cols + j] /= sum;
    }
  }
}

// ====== 测试框架 ======
struct BenchmarkResult {
  const char* name;
  int size_param;
  double elapsed_sec;
  double gflops;
  int repetitions;
};

void run_benchmark(const char* name, void (*fn)(), int reps, BenchmarkResult* result) {
  // warmup
  for (int i = 0; i < 3; i++) fn();

  double start = now_sec();
  for (int i = 0; i < reps; i++) fn();
  double elapsed = now_sec() - start;

  result->name = name;
  result->elapsed_sec = elapsed;
  result->repetitions = reps;
}

// 分配对齐内存
float* alloc_aligned(size_t n) {
  float* p = nullptr;
  posix_memalign((void**)&p, 64, n * sizeof(float));
  return p;
}

int main() {
  printf("============================================\n");
  printf("  XLA LLM LLM LLM LLM LLM LLM (Phytium FTC664/FTC310)\n");
  printf("  ARMv8 NEON 128-bit\n");
  printf("============================================\n\n");

  // ====== GEMM 128x128x128 ======
  {
    const int M = 128, N = 128, K = 128;
    float* A = alloc_aligned(M * K);
    float* B = alloc_aligned(K * N);
    float* C = alloc_aligned(M * N);
    for (int i = 0; i < M * K; i++) A[i] = (float)rand() / RAND_MAX;
    for (int i = 0; i < K * N; i++) B[i] = (float)rand() / RAND_MAX;

    auto fn = [&]() { gemm_naive(A, B, C, M, N, K); };
    // 跑一次测时间（GEMM 128x128x128 太大，只测少量次数）
    double start = now_sec();
    fn();
    fn();
    fn();
    double elapsed = now_sec() - start;

    double gflops = (2.0 * M * N * K) / (elapsed / 3.0) * 1e-9;
    printf("[GEMM]       f32[%d,%d]x[%d,%d]  %.3f ms/iter  %.2f GFLOPS\n",
           M, K, K, N, elapsed * 1000 / 3, gflops);

    free(A); free(B); free(C);
  }

  // ====== LayerNorm 128x128 ======
  {
    const int R = 128, C = 128;
    float* input  = alloc_aligned(R * C);
    float* gamma  = alloc_aligned(C);
    float* beta   = alloc_aligned(C);
    float* output = alloc_aligned(R * C);
    for (int i = 0; i < R * C; i++) input[i] = (float)rand() / RAND_MAX;
    for (int i = 0; i < C; i++) { gamma[i] = 1.0f; beta[i] = 0.0f; }

    auto fn = [&]() { layernorm_naive(input, gamma, beta, output, R, C); };
    double start = now_sec();
    int reps = 1000;
    for (int i = 0; i < reps; i++) fn();
    double elapsed = now_sec() - start;

    printf("[LayerNorm]  f32[%d,%d]      %.3f us/iter  (%d reps)\n",
           R, C, elapsed * 1e6 / reps, reps);

    free(input); free(gamma); free(beta); free(output);
  }

  // ====== GELU 4096 ======
  {
    const int N = 4096;
    float* input  = alloc_aligned(N);
    float* output = alloc_aligned(N);
    for (int i = 0; i < N; i++) input[i] = (float)rand() / RAND_MAX - 0.5f;

    auto fn = [&]() { gelu_naive(input, output, N); };
    double start = now_sec();
    int reps = 5000;
    for (int i = 0; i < reps; i++) fn();
    double elapsed = now_sec() - start;

    printf("[GELU]       f32[%d]        %.3f us/iter  (%d reps)\n",
           N, elapsed * 1e6 / reps, reps);

    free(input); free(output);
  }

  // ====== Softmax 128x128 ======
  {
    const int R = 128, C = 128;
    float* input  = alloc_aligned(R * C);
    float* output = alloc_aligned(R * C);
    for (int i = 0; i < R * C; i++) input[i] = (float)rand() / RAND_MAX;

    auto fn = [&]() { softmax_naive(input, output, R, C); };
    double start = now_sec();
    int reps = 500;
    for (int i = 0; i < reps; i++) fn();
    double elapsed = now_sec() - start;

    printf("[Softmax]    f32[%d,%d]     %.3f us/iter  (%d reps)\n",
           R, C, elapsed * 1e6 / reps, reps);

    free(input); free(output);
  }

  printf("\n============================================\n");
  printf("  测试环境: FTC664 x2 + FTC310 x2, ARMv8 NEON\n");
  printf("  编译器: LLVM clang-14, -mcpu=neoverse-n1\n");
  printf("  注: 本基线使用朴素C++实现，未使用NEON内联\n");
  printf("      后续XLA优化版本将利用NEON向量化\n");
  printf("============================================\n");

  return 0;
}
