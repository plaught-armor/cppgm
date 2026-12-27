// [dcl.type.class.deduct]: the placeholder declares an object, not a reference.
template<class T> struct Box { T value; Box(T v): value(v) {} };
int main() {
  Box<int> boxes[1] = { 1 };
  for (Box& box : boxes) return box.value;
}
