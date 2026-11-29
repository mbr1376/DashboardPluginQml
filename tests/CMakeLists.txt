find_package(Qt6 6.8 REQUIRED COMPONENTS QuickTest)

qt_add_executable(tst_dynamicdashboard
    quick_test_main.cpp
)

target_link_libraries(tst_dynamicdashboard
    PRIVATE
        Qt6::QuickTest
)

add_dependencies(tst_dynamicdashboard DashboardPlugin)

add_test(
    NAME tst_dynamicdashboard
    COMMAND tst_dynamicdashboard
        -input "${CMAKE_CURRENT_SOURCE_DIR}"
)

set_tests_properties(tst_dynamicdashboard PROPERTIES
    ENVIRONMENT
        "QML2_IMPORT_PATH=${DASHBOARD_QML_IMPORT_PATH};QT_QPA_PLATFORM=offscreen"
    WORKING_DIRECTORY "${CMAKE_BINARY_DIR}"
)
