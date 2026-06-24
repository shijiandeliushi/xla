/* SLP 向量化效果对比测试
 * 编译两个版本：
 *   SLP ON:  clang --target=aarch64-... -O2 -march=armv8-a
 *   SLP OFF: clang --target=aarch64-... -O2 -march=armv8-a -fno-slp-vectorize
 */
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <ctime>
#include <cstring>

double now_sec() {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return ts.tv_sec + ts.tv_nsec * 1e-9;
}

// LayerNorm 风格的 element-wise 计算（SLP 容易合并的操作）
void layernorm_elemwise(const float* a, const float* b, const float* c,
                        float* out, int n) {
  for (int i = 0; i < n; i++) {
    float tmp1 = a[i] + b[i];       // 独立语句1
    float tmp2 = tmp1 * c[i];       // 独立语句2
    float tmp3 = tmp2 - a[i];       // 独立语句3
    out[i] = tmp3 + b[i];           // 独立语句4 — SLP 可合并为向量操作
  }
}

// GELU 风格：包含 tanh 的 element-wise
void gelu_elemwise(const float* x, float* out, int n) {
  for (int i = 0; i < n; i++) {
    float v = x[i];
    float v3 = v * v * v;
    float inner = 0.7978845608f * (v + 0.044715f * v3);
    out[i] = 0.5f * v * (1.0f + tanhf(inner));
  }
}

// ReLU + Add + Mul 组合
void relu_add_mul(const float* a, const float* b, float* out, int n) {
  for (int i = 0; i < n; i++) {
    float r = a[i] > 0 ? a[i] : 0;  // ReLU
    float s = r + b[i];              // Add
    out[i] = s * 0.5f;               // Mul — 三条语句可被 SLP 合并
  }
}

void init_random(float* arr, int n) {
  for (int i = 0; i < n; i++)
    arr[i] = ((float)rand() / RAND_MAX) * 2.0f - 1.0f;
}

int main() {
  const int N = 8192;
  const int REPS = 10000;
  float *a, *b, *c, *out;
  posix_memalign((void**)&a, 64, N * sizeof(float));
  posix_memalign((void**)&b, 64, N * sizeof(float));
  posix_memalign((void**)&c, 64, N * sizeof(float));
  posix_memalign((void**)&out, 64, N * sizeof(float));

  init_random(a, N);
  init_random(b, N);
  init_random(c, N);

  printf("=== SLP ===\n");
#ifdef SLP_OFF
  printf("SLP: OFF (-fno-slp-vectorize)\n");
#else
  printf("SLP: ON  (默认)\n");
#endif
  printf("数据规模: %d elements, %d reps\n", N, REPS);

  // LayerNorm elemwise
  {
    double start = now_sec();
    for (int r = 0; r < REPS; r++)
      layernorm_elemwise(a, b, c, out, N);
    double elapsed = now_sec() - start;
    printf("[LayerNorm-elemwise] %.3f ns/elem, %.3f us/rep\n",
           elapsed * 1e9 / (N * REPS), elapsed * 1e6 / REPS);
  }

  // GELU elemwise
  {
    double start = now_sec();
    for (int r = 0; r < REPS; r++)
      gelu_elemwise(a, out, N);
    double elapsed = now_sec() - start;
    printf("[GELU-elemwise]     %.3f ns/elem, %.3f us/rep\n",
           elapsed * 1e9 / (N * REPS), elapsed * 1e6 / REPS);
  }

  // ReLU+Add+Mul
  {
    double start = now_sec();
    for (int r = 0; r < REPS; r++)
      relu_add_mul(a, b, out, N);
    double elapsed = now_sec() - start;
    printf("[ReLU+Add+Mul]     %.3f ns/elem, %.3f us/rep\n",
           elapsed * 1e9 / (N * REPS), elapsed * 1e6 / REPS);
  }

  free(a); free(b); free(c); free(out);
  return 0;
}
