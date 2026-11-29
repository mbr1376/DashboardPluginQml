cmake_minimum_required(VERSION 3.21)

project(DashboardInstalledConsumer LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Dashboard 1.0 REQUIRED CONFIG)

add_executable(dashboard_consumer main.cpp)
target_link_libraries(dashboard_consumer PRIVATE Dashboard::DashboardPlugin)
