# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appAcademy_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appAcademy_autogen.dir\\ParseCache.txt"
  "appAcademy_autogen"
  )
endif()
