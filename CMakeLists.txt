# cmd 层：fatal / linker

target_include_directories(app PRIVATE fatal)
# init/thread 的 include 由 framework/init/CMakeLists.txt 全局加入（thread_registry.hpp）
target_sources(app PRIVATE fatal/fatal.cpp)
