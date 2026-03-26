cmake_minimum_required(VERSION 3.21)

project(crmusr2_offline_data LANGUAGES NONE)

include(GNUInstallDirs)

set(crmusr2_offline_data_build_dir ${CMAKE_BINARY_DIR}/data)
set(crmusr2_offline_data_install_dir ${CMAKE_INSTALL_DATAROOTDIR}/CRMuSR2/data)
file(MAKE_DIRECTORY ${crmusr2_offline_data_build_dir})

set(crmusr2_offline_data_sh ${PROJECT_SOURCE_DIR}/crmusr2_offline_data.sh)
configure_file(${crmusr2_offline_data_sh} ${crmusr2_offline_data_build_dir} COPYONLY)
install(FILES ${crmusr2_offline_data_sh} DESTINATION ${crmusr2_offline_data_install_dir})

file(GLOB GEOMETRY_STL ${PROJECT_SOURCE_DIR}/geometry/*.stl)
file(MAKE_DIRECTORY ${crmusr2_offline_data_build_dir}/geometry)
foreach(_stl ${GEOMETRY_STL})
  configure_file(${_stl} ${crmusr2_offline_data_build_dir}/geometry COPYONLY)
  install(FILES ${_stl} DESTINATION ${crmusr2_offline_data_install_dir}/geometry)
endforeach()
