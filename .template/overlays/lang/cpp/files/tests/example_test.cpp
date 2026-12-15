#include "example/example.hpp"

int main() {
  constexpr int kLhs = 2;
  constexpr int kRhs = 3;
  constexpr int kSum = 5;
  return example::add(kLhs, kRhs) == kSum ? 0 : 1;
}
