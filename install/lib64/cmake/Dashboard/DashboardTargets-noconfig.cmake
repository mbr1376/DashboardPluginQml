#----------------------------------------------------------------
# Generated CMake target import file.
#----------------------------------------------------------------

# Commands may need to know the format version.
set(CMAKE_IMPORT_FILE_VERSION 1)

# Import target "Dashboard::DashboardPlugin" for configuration ""
set_property(TARGET Dashboard::DashboardPlugin APPEND PROPERTY IMPORTED_CONFIGURATIONS NOCONFIG)
set_target_properties(Dashboard::DashboardPlugin PROPERTIES
  IMPORTED_LINK_DEPENDENT_LIBRARIES_NOCONFIG "Qt6::QuickControls2;Qt6::QuickDialogs2;Qt6::Network;Qt6::Sql"
  IMPORTED_LOCATION_NOCONFIG "${_IMPORT_PREFIX}/qml/Dashboard/libDashboardPlugin.so"
  IMPORTED_SONAME_NOCONFIG "libDashboardPlugin.so"
  )

list(APPEND _cmake_import_check_targets Dashboard::DashboardPlugin )
list(APPEND _cmake_import_check_files_for_Dashboard::DashboardPlugin "${_IMPORT_PREFIX}/qml/Dashboard/libDashboardPlugin.so" )

# Commands beyond this point should not need to know the version.
set(CMAKE_IMPORT_FILE_VERSION)
