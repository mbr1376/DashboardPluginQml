find_package(Qt6 6.8 REQUIRED COMPONENTS QuickTest)

file(GLOB DASHBOARD_QML_TEST_FILES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/tst_*.qml"
)
if(NOT DASHBOARD_QML_TEST_FILES)
    message(FATAL_ERROR "No Qt Quick Test files (tst_*.qml) were found.")
endif()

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
        -import "${DASHBOARD_QML_IMPORT_PATH}"
)

set_tests_properties(tst_dynamicdashboard PROPERTIES
    ENVIRONMENT "QT_QPA_PLATFORM=offscreen"
    WORKING_DIRECTORY "${CMAKE_BINARY_DIR}"
)
