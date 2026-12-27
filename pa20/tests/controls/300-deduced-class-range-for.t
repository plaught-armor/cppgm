// C++17 [stmt.ranged]: the for-range-declaration is initialized by *__begin,
// so its decl-specifier may be a placeholder for a deduced class type.
template<class K, class V> struct Pair {
  K key; V value;
  Pair(const K& k, const V& v): key(k), value(v) {}
};
template<class T> struct Box { T value; Box(T v): value(v) {} };
template<class A = int, class B = int> struct Defaulted { A first; B second; };
struct Table {
  Defaulted<> items[2];
  const Defaulted<>* begin() const { return items; }
  const Defaulted<>* end() const { return items + 2; }
};
template<class A, class B> struct Same { static const bool value = false; };
template<class A> struct Same<A, A> { static const bool value = true; };
template<class Range> long dependent(const Range& range) {
  long sum = 0;
  for (const Pair item : range) sum += item.key + item.value;
  return sum;
}
template<class T> long independent(T start) {
  Pair<int, long> items[2] = { { 1, 2 }, { 3, 4 } };
  for (Pair item : items) start += item.key * item.value;
  return start;
}
int main() {
  Pair<int, long> pairs[2] = { { 1, 2 }, { 3, 4 } };
  int numbers[3] = { 1, 2, 3 };
  Table table = { { { 5, 6 }, { 7, 8 } } };
  long sum = 0;
  for (Box box : numbers) {
    static_assert(Same<decltype(box), Box<int>>::value, "deduced from the element");
    sum += box.value;
  }
  for (Defaulted item : table) sum += item.first * item.second;
  auto lambda = [](auto& range) {
    long values = 0;
    for (Pair item : range) values += item.value;
    return values;
  };
  return !(sum == 92 && dependent(pairs) == 10 && independent(1L) == 15 && lambda(pairs) == 6);
}
