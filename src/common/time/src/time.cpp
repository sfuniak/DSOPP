#include "common/time/time.hpp"

#include <iomanip>
#include <string>

namespace {
std::string convertTimePointToString(const dsopp::time& time_point) {
  const auto system_now = std::chrono::system_clock::now();
  const auto clock_now = dsopp::time::clock::now();
  const auto system_time_point =
      std::chrono::time_point_cast<std::chrono::system_clock::duration>(system_now + (time_point - clock_now));
  std::time_t time = std::chrono::system_clock::to_time_t(system_time_point);
  auto ms = std::chrono::duration_cast<std::chrono::milliseconds>(time_point.time_since_epoch()) -
            std::chrono::duration_cast<std::chrono::seconds>(time_point.time_since_epoch());
  std::stringstream ss;
  ss << std::put_time(std::localtime(&time), "%H h %M m %S s ");
  return ss.str() + std::to_string(ms.count()) + std::string(" ms");
}
}  // namespace

std::ostream& dsopp::operator<<(std::ostream& os, const dsopp::time& time_point) {
  os << convertTimePointToString(time_point);
  return os;
}
